package com.joinin.mvc.service;

import com.join_in.common_models.GroupRpGatewayService;
import com.joinin.mvc.mappers.GroupMapper;
import com.joinin.mvc.model.Group;
import com.joinin.mvc.service.contract.GroupService;
import com.joinin.mvc.service.feign.GatewayClient;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
@Slf4j
public class GroupServiceImpl implements GroupService {

    private final GatewayClient gatewayClient;
    private final GroupMapper groupMapper;

    @Override
    public List<Group> retrieveProfileJoinedGroups(String identity) {
        List<GroupRpGatewayService> groupRpGatewayServices = gatewayClient.retrieveProfileJoinedGroups(identity);
        log.info("Retrieve profile joined groups from API gateway. Profile identity: " + identity);
        return groupRpGatewayServices
                .stream()
                .map(groupMapper::fromGroupRpGatewayServicetoGroup)
                .toList();
    }

    @Override
    public List<Group> retrieveProfileSuggestedGroups(String identity) {
        List<GroupRpGatewayService> groupRpGatewayServices = gatewayClient.retrieveSuggestedGroups(identity);
        log.info("Retrieve profile suggested groups from API gateway. Profile identity: " + identity);
        return groupRpGatewayServices
                .stream()
                .map(groupMapper::fromGroupRpGatewayServicetoGroup)
                .toList();
    }

    @Override
    public Group retrieveGroup(String groupIdentity) {
        GroupRpGatewayService groupRpGatewayServices = gatewayClient.retrieveGroup(groupIdentity);
        log.info("Retrieve group from API gateway. Group identity: " + groupIdentity);
        return groupMapper.fromGroupRpGatewayServicetoGroup(groupRpGatewayServices);
    }

    @Override
    public int retrieveGroupMembersCount(String groupIdentity) {
        int membersCount = gatewayClient.retrieveGroupMembersCount(groupIdentity);
        log.info("Retrieve group members cou t. Group identity: " + groupIdentity);
        return membersCount;
    }
}
