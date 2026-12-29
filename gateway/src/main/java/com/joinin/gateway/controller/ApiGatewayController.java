package com.joinin.gateway.controller;

import com.join_in.common_models.*;
import com.joinin.gateway.service.contract.*;
import com.joinin.gateway.service.feign.MessageServiceClient;
import lombok.AllArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@RestController
@AllArgsConstructor
public class ApiGatewayController {

    private final IdentityService identityService;
    private final MediaService mediaService;
    private final ProfileService profileService;
    private final RelationshipService relationshipService;
    private final PostService postService;
    private final GroupService groupService;
    private final ReactionService reactionService;
    private final SearchService searchService;
    private final NotificationService notificationService;
    private final MessageService messageService;
    private final MessageServiceClient messageServiceClient;

    @PostMapping("/email/{email}/unique")
    public boolean isEmailUnique(@PathVariable("email") String email) {
        return identityService.isEmailUnique(email);
    }

    @PostMapping("/register")
    public void registerUser(@RequestBody RegisterUserMVCRq registerUserMVCRq) {
        identityService.registerUser(registerUserMVCRq);
    }

    @GetMapping("/profile/{identity}/profile-image")
    public String retrieveProfileImage(@PathVariable String identity) {
        return mediaService.retrieveProfileImage(identity);
    }

    @GetMapping("/profile/{identity}/background-image")
    public String retrieveProfileBackgroundImage(@PathVariable String identity) {
        return mediaService.retrieveProfileBackgroundImage(identity);
    }

    @GetMapping(value = "/profile/{identity}/album-images", produces = MediaType.APPLICATION_JSON_VALUE)
    public List<String> retrieveProfileAlbumImages(@PathVariable String identity) {
        return mediaService.retrieveProfileAlbumImages(identity);
    }

    @GetMapping("/profile/{identity}")
    public ProfileRpGatewayService retrieveProfileByIdentity(@PathVariable String identity) {
        return profileService.retrieveProfileByIdentity(identity);
    }

    @GetMapping("/profile/{identity}/names")
    public String retrieveProfileNames(@PathVariable String identity) {
        return profileService.retrieveProfileNames(identity);
    }

    @GetMapping("/profile/{identity}/friends")
    public List<ProfileFriendsRpGatewayService> retrieveFriends(@PathVariable String identity) {
        return relationshipService.retrieveFriends(identity);
    }

    @GetMapping("/profile/{identity}/posts")
    public List<PostRpGatewayService> retrieveProfilePosts(@PathVariable String identity) {
        return postService.retrieveProfilePosts(identity);
    }

    @GetMapping("/profile/{identity}/joined-groups")
    public List<GroupRpGatewayService> retrieveProfileJoinedGroups(@PathVariable String identity) {
        return groupService.retrieveProfileJoinedGroups(identity);
    }

    @GetMapping("/profile/{identity}/suggested-groups")
    public List<GroupRpGatewayService> retrieveSuggestedGroups(@PathVariable("identity") String identity) {
        return groupService.retrieveSuggestedGroups(identity);
    }

    @GetMapping("/profile/{identity}/posts/count")
    public int retrieveProfilePostsCount(@PathVariable String identity) {
        return postService.retrieveProfilePostsCount(identity);
    }

    @GetMapping("/profile/{identity}/comments/count")
    public int retrieveProfileCommentsCount(@PathVariable String identity) {
        return postService.retrieveProfileCommentsCount(identity);
    }

    @GetMapping("/profile/{identity}/friends/count")
    public int retrieveProfilesFriendsCount(@PathVariable String identity) {
        return relationshipService.retrieveFriendsCount(identity);
    }

    @GetMapping("/profile/{identity}/frienship/requests")
    public List<ProfileFriendsRpGatewayService> retrieveFriendshipRequests(@PathVariable String identity) {
        return relationshipService.retrieveFriendshipRequests(identity);
    }

    @GetMapping("/profile/{identity}/reactions/count")
    public int retrievePostsAndCommentsReactionsCount(@PathVariable String identity) {
        return reactionService.retrievePostsAndCommentsReactionsCount(identity);
    }

    @GetMapping("/profile/{identity}/search/history")
    public List<String> retrieveProfileSearchKeywords(@PathVariable String identity) {
        return searchService.retrieveProfileSearchKeywords(identity);
    }

    @GetMapping("/profile/{identity}/notifications")
    public List<NotificationRpGatewayService> retrieveProfileNotifications(@PathVariable("identity") String identity) {
        return notificationService.retrieveProfileNotifications(identity);
    }

    @GetMapping("/profile/{identity}/family/members")
    public List<FamilyMemberRpGatewayService> retrieveProfileFamilyMembers(@PathVariable("identity") String identity) {
        return relationshipService.retrieveProfileFamilyMembers(identity);
    }

    @GetMapping("/profile/{identity}/conversations")
    public List<ConversationRpGatewayService> retrieveProfileConversations(@PathVariable("identity") String identity) {
        return messageService.retrieveProfileConversations(identity);
    }

    @GetMapping("/profile/{identity}/online-status")
    public String retrieveProfileOnlineStatus(@PathVariable("identity") String identity) {
        return messageServiceClient.retrieveProfileOnlineStatus(identity);
    }

    @PostMapping("/profile/{identity}/online")
    public void updateProfileOnlineStatus(@PathVariable("identity") String identity) {
        messageService.updateProfileOnlineStatus(identity);
    }

    @PostMapping("/profile/{identity}/offline")
    public void updateProfileOfflineStatus(@PathVariable("identity") String identity) {
        messageService.updateProfileOfflineStatus(identity);
    }

    @GetMapping("/profile/{identity}/friend/suggestions")
    public List<ProfileFriendsRpGatewayService> retrieveFriendSuggestions(@PathVariable("identity") String identity) {
        return relationshipService.retrieveFriendSuggestions(identity);
    }

    @GetMapping("/profile/{identity}/feed")
    public List<PostRpGatewayService> retrieveProfileFeedPosts(@PathVariable("identity") String identity) {
        return postService.retrieveProfileFeedPosts(identity);
    }

    @PostMapping(value = "/profile/{identity}/edit", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public void editProfile(@PathVariable("identity") String identity,
                            @RequestPart("profile") EditProfileGatewayRq editProfileGatewayRq,
                            @RequestPart(value = "profileImage", required = false) MultipartFile profileImage,
                            @RequestPart(value = "backgroundImage", required = false) MultipartFile backgroundImage) {
        profileService.editProfile(identity, editProfileGatewayRq, profileImage, backgroundImage);
    }

    @PostMapping(value = "/profile/{identity}/update/profile/image", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public void updateProfileImage(@PathVariable("identity") String identity,
                                   @RequestPart("profileImage") MultipartFile profileImage) {
        mediaService.updateProfileImage(identity, profileImage);
    }

    @PostMapping(value = "/profile/{identity}/update/background/image", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public void updateBackgroundImage(@PathVariable("identity") String identity,
                                      @RequestPart("backgroundImage") MultipartFile backgroundImage) {
        mediaService.updateBackgroundImage(identity, backgroundImage);
    }

    @PostMapping(value = "/profile/{identity}/upload/album/image", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public void uploadAlbumImage(@PathVariable("identity") String identity,
                                 @RequestPart("albumImage") MultipartFile albumImage) {
        mediaService.uploadAlbumImage(identity, albumImage);
    }

    @PostMapping("/profile/{profileIdentity}/friend/{friendIdentity}/unfriend")
    public void unfriend(@PathVariable("profileIdentity") String profileIdentity, @PathVariable("friendIdentity") String friendIdentity) {
        relationshipService.unfriend(profileIdentity, friendIdentity);
    }

    @PostMapping("/profile/{identity}/post")
    public void postAPost(@PathVariable("identity") String identity, @RequestBody PostGatewayRq postGatewayRq) {
        postService.postAPost(identity, postGatewayRq);
    }

    @DeleteMapping("/profile/{profileIdentity}/post/{postIdentity}")
    public void deleteAPost(@PathVariable("profileIdentity") String profileIdentity,
                            @PathVariable("postIdentity") String postIdentity) {
        postService.deleteAPost(profileIdentity, postIdentity);
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/comment")
    public void postAComment(@PathVariable("profileIdentity") String profileIdentity,
                             @PathVariable("postIdentity") String postIdentity,
                             @RequestBody CommentGatewayRq commentGatewayRq,
                             @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                             @RequestParam("commentAuthorFirstName") String commentAuthorFirstName,
                             @RequestParam("commentAuthorLastName") String commentAuthorLastName) {
        postService.postAComment(profileIdentity, postIdentity, commentGatewayRq,
                postAuthorIdentity, commentAuthorFirstName, commentAuthorLastName);
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/like")
    public void likeAPost(@PathVariable("profileIdentity") String profileIdentity,
                          @PathVariable("postIdentity") String postIdentity,
                          @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                          @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                          @RequestParam("reactionAuthorLastName") String reactionAuthorLastName) {
        reactionService.likeAPost(profileIdentity, postIdentity, postAuthorIdentity,
                reactionAuthorFirstName, reactionAuthorLastName);
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/dislike")
    public void dislikeAPost(@PathVariable("profileIdentity") String profileIdentity,
                             @PathVariable("postIdentity") String postIdentity,
                             @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                             @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                             @RequestParam("reactionAuthorLastName") String reactionAuthorLastName) {
        reactionService.dislikeAPost(profileIdentity, postIdentity, postAuthorIdentity,
                reactionAuthorFirstName, reactionAuthorLastName);
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/haha")
    public void hahaAPost(@PathVariable("profileIdentity") String profileIdentity,
                          @PathVariable("postIdentity") String postIdentity,
                          @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                          @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                          @RequestParam("reactionAuthorLastName") String reactionAuthorLastName) {
        reactionService.hahaAPost(profileIdentity, postIdentity, postAuthorIdentity,
                reactionAuthorFirstName, reactionAuthorLastName);
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/angry")
    public void angryAPost(@PathVariable("profileIdentity") String profileIdentity,
                           @PathVariable("postIdentity") String postIdentity,
                           @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                           @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                           @RequestParam("reactionAuthorLastName") String reactionAuthorLastName) {
        reactionService.angryAPost(profileIdentity, postIdentity, postAuthorIdentity,
                reactionAuthorFirstName, reactionAuthorLastName);
    }

    @PostMapping("/profile/{profileIdentity}/comment/{commentIdentity}/like")
    public void likeAComment(@PathVariable("profileIdentity") String profileIdentity,
                             @PathVariable("commentIdentity") String commentIdentity,
                             @RequestParam("commentAuthorIdentity") String commentAuthorIdentity,
                             @RequestParam("postIdentity") String postIdentity,
                             @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                             @RequestParam("reactionAuthorLastName") String reactionAuthorLastName) {
        reactionService.likeAComment(profileIdentity, commentIdentity, commentAuthorIdentity,
                postIdentity, reactionAuthorFirstName, reactionAuthorLastName);
    }

    @PostMapping("/profile/{profileIdentity}/comment/{commentIdentity}/dislike")
    public void dislikeAComment(@PathVariable("profileIdentity") String profileIdentity,
                                @PathVariable("commentIdentity") String commentIdentity,
                                @RequestParam("commentAuthorIdentity") String commentAuthorIdentity,
                                @RequestParam("postIdentity") String postIdentity,
                                @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                                @RequestParam("reactionAuthorLastName") String reactionAuthorLastName) {
        reactionService.dislikeAComment(profileIdentity, commentIdentity, commentAuthorIdentity,
                postIdentity, reactionAuthorFirstName, reactionAuthorLastName);
    }

    @GetMapping("/group/{groupIdentity}/posts-count")
    public int retrieveGroupPostsCount(@PathVariable("groupIdentity") String groupIdentity) {
        return postService.retrieveGroupPostsCount(groupIdentity);
    }

    @GetMapping("/group/{groupIdentity}")
    public GroupRpGatewayService retrieveGroup(@PathVariable("groupIdentity") String groupIdentity) {
        return groupService.retrieveGroup(groupIdentity);
    }

    @GetMapping("/group/{groupIdentity}/members-count")
    public int retrieveGroupMembersCount(@PathVariable("groupIdentity") String groupIdentity) {
        return groupService.retrieveGroupMembersCount(groupIdentity);
    }

    @GetMapping("/group/{identity}/posts")
    public List<PostRpGatewayService> retrieveGroupsPostsByGroupIdentity(@PathVariable String identity) {
        return postService.retrieveGroupsPostsByGroupIdentity(identity);
    }

    @GetMapping("/post/{identity}")
    public EditPostRpGatewayService retrievePostByPostIdentity(@PathVariable String identity) {
        return postService.retrievePostByPostIdentity(identity);
    }

    @PostMapping("/post")
    public void updateAPost(@RequestBody EditPostGatewayRq editPostGatewayRq) {
        postService.updateAPost(editPostGatewayRq);
    }

    @GetMapping("/health")
    public String health() {
        return "API Gateway service is HEALTHY.";
    }
}
