package com.joinin.group.service;

import com.join_in.common_models.GroupRpGroupService;
import com.join_in.common_models.GroupRpImageService;
import com.joinin.group.mapper.GroupsMapper;
import com.joinin.group.model.Group;
import com.joinin.group.repository.GroupRepository;
import com.joinin.group.service.contract.GroupService;
import com.joinin.group.service.feign.MediaServiceClient;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.*;

@Slf4j
@Service
@RequiredArgsConstructor
public class GroupServiceImpl implements GroupService {

    private final GroupRepository groupRepository;
    private final GroupsMapper groupsMapper;
    private final MediaServiceClient mediaServiceClient;

    @Override
    public List<GroupRpGroupService> retrieveProfileJoinedGroups(String identity) {
        List<Group> joinedGroups = groupRepository.findAllJoinedGroupsByProfileIdentity(identity);

        log.info("Retrieve profile joined groups. Profile identity: {}", identity);

        return retrieveGroupsWithImages(joinedGroups);
    }

    @Override
    public List<GroupRpGroupService> retrieveProfileSuggestedGroups(String identity) {
        List<Group> suggestedGroups = groupRepository.findAllSuggestedGroupsByProfileIdentity(identity);

        log.info("Retrieve profile suggested groups. Profile identity: {}", identity);

        return retrieveGroupsWithImages(suggestedGroups);
    }

    @Override
    public int retrieveGroupMembersCount(String identity) {
        int groupMembersCount = groupRepository.retrieveGroupMembersCount(identity);
        log.info("Retrieve group members count. Group identity: " + identity);
        return groupMembersCount;
    }

    @Override
    public GroupRpGroupService retrieveGroup(String identity) {
        Group group = groupRepository.findGroupByIdentity(identity);
        log.info("Retrieve a group. Identity: " + identity);
        return retrieveGroupsWithImages(List.of(group)).getFirst();
    }

    private List<GroupRpGroupService> retrieveGroupsWithImages(List<Group> groups) {
        if (groups == null || groups.isEmpty()) {
            return new ArrayList<>();
        }

        List<String> groupIdentities = retrieveGroupsIdentities(groups);

        List<GroupRpImageService> groupImages =
                mediaServiceClient.retrieveGroupsImages(groupIdentities);

        Map<String, String> imagesByGroupIdentity = new HashMap<>();

        if (groupImages != null) {
            groupImages.forEach(groupImage ->
                    imagesByGroupIdentity.put(groupImage.identity(), groupImage.image()));
        }

        return groups.stream()
                .map(group ->
                        groupsMapper.fromGrouptoGroupRpGroupService(group, imagesByGroupIdentity.get(group.getIdentity())))
                .toList();
    }

    private List<String> retrieveGroupsIdentities(List<Group> groups) {
        return groups.stream().map(Group::getIdentity).toList();
    }
}
