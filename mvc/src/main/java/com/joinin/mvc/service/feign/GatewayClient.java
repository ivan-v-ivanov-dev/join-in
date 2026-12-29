package com.joinin.mvc.service.feign;

import com.join_in.common_models.*;
import com.joinin.mvc.configuration.FeignMultipartConfig;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@FeignClient(name = "${gateway.service.feign.client.name}", url = "${gateway.service.url}", configuration = FeignMultipartConfig.class)
public interface GatewayClient {

    @GetMapping("/health")
    String health();

    @PostMapping("/email/{email}/unique")
    boolean isEmailUnique(@PathVariable("email") String email);

    @PostMapping("/register")
    void registerUser(@RequestBody RegisterUserMVCRq registerUserMVCRq);

    @GetMapping(value = "/profile/{identity}/profile-image", produces = "image/webp")
    String retrieveProfileImage(@PathVariable String identity);

    @GetMapping(value = "/profile/{identity}/background-image", produces = "image/webp")
    String retrieveProfileBackgroundImage(@PathVariable String identity);

    @GetMapping(value = "/profile/{identity}/album-images", produces = MediaType.APPLICATION_JSON_VALUE)
    List<String> retrieveProfileAlbumImages(@PathVariable String identity);

    @GetMapping("/profile/{identity}")
    ProfileRpGatewayService retrieveProfileByIdentity(@PathVariable String identity);

    @GetMapping("/profile/{identity}/names")
    String retrieveProfileNames(@PathVariable String identity);

    @GetMapping("/profile/{identity}/friends")
    List<ProfileFriendsRpGatewayService> retrieveFriends(@PathVariable String identity);

    @GetMapping("/profile/{identity}/posts")
    List<PostRpGatewayService> retrieveProfilePosts(@PathVariable String identity);

    @GetMapping("/profile/{identity}/joined-groups")
    List<GroupRpGatewayService> retrieveProfileJoinedGroups(@PathVariable String identity);

    @GetMapping("/profile/{identity}/suggested-groups")
    List<GroupRpGatewayService> retrieveSuggestedGroups(@PathVariable("identity") String identity);

    @GetMapping("/profile/{identity}/frienship/requests")
    List<ProfileFriendsRpGatewayService> retrieveFriendshipRequests(@PathVariable String identity);

    @GetMapping("/profile/{identity}/posts/count")
    int retrieveProfilePostsCount(@PathVariable String identity);

    @GetMapping("/profile/{identity}/comments/count")
    int retrieveProfileCommentsCount(@PathVariable String identity);

    @GetMapping("/profile/{identity}/reactions/count")
    int retrievePostsAndCommentsReactionsCount(@PathVariable String identity);

    @GetMapping("/profile/{identity}/friends/count")
    int retrieveProfilesFriendsCount(@PathVariable String identity);

    @GetMapping("/profile/{identity}/search/history")
    List<String> retrieveProfileSearchKeywords(@PathVariable String identity);

    @GetMapping("/profile/{identity}/notifications")
    List<NotificationRpGatewayService> retrieveProfileNotifications(@PathVariable("identity") String identity);

    @GetMapping("/profile/{identity}/family/members")
    List<FamilyMemberRpGatewayService> retrieveProfileFamilyMembers(@PathVariable("identity") String identity);

    @GetMapping("/profile/{identity}/conversations")
    List<ConversationRpGatewayService> retrieveProfileConversations(@PathVariable("identity") String identity);

    @GetMapping("/profile/{identity}/online-status")
    String retrieveProfileOnlineStatus(@PathVariable("identity") String identity);

    @PostMapping("/profile/{identity}/online")
    void updateProfileOnlineStatus(@PathVariable("identity") String identity);

    @PostMapping("/profile/{identity}/offline")
    void updateProfileOfflineStatus(@PathVariable("identity") String identity);

    @GetMapping("/profile/{identity}/friend/suggestions")
    List<ProfileFriendsRpGatewayService> retrieveFriendSuggestions(@PathVariable("identity") String identity);

    @GetMapping("/profile/{identity}/feed")
    List<PostRpGatewayService> retrieveProfileFeedPosts(@PathVariable("identity") String identity);

    @PostMapping(value = "/profile/{identity}/edit", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    void editProfile(@PathVariable("identity") String identity,
                     @RequestPart("profile") EditProfileGatewayRq editProfileGatewayRq,
                     @RequestPart(value = "profileImage", required = false) MultipartFile profileImage,
                     @RequestPart(value = "backgroundImage", required = false) MultipartFile backgroundImage);

    @PostMapping(value = "/profile/{identity}/update/profile/image", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    void updateProfileImage(@PathVariable("identity") String identity,
                            @RequestPart("profileImage") MultipartFile profileImage);

    @PostMapping(value = "/profile/{identity}/update/background/image", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    void updateBackgroundImage(@PathVariable("identity") String identity,
                               @RequestPart("backgroundImage") MultipartFile backgroundImage);

    @PostMapping(value = "/profile/{identity}/upload/album/image", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    void uploadAlbumImage(@PathVariable("identity") String identity,
                          @RequestPart("albumImage") MultipartFile albumImage);

    @PostMapping("/profile/{profileIdentity}/friend/{friendIdentity}/unfriend")
    void unfriend(@PathVariable("profileIdentity") String profileIdentity, @PathVariable("friendIdentity") String friendIdentity);

    @PostMapping("/profile/{identity}/post")
    void postAPost(@PathVariable("identity") String identity, @RequestBody PostGatewayRq postGatewayRq);

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/comment")
    void postAComment(@PathVariable("profileIdentity") String profileIdentity,
                      @PathVariable("postIdentity") String postIdentity,
                      @RequestBody CommentGatewayRq commentGatewayRq,
                      @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                      @RequestParam("commentAuthorFirstName") String commentAuthorFirstName,
                      @RequestParam("commentAuthorLastName") String commentAuthorLastName);

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/like")
    void likeAPost(@PathVariable("profileIdentity") String profileIdentity,
                   @PathVariable("postIdentity") String postIdentity,
                   @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                   @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                   @RequestParam("reactionAuthorLastName") String reactionAuthorLastName);

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/dislike")
    void dislikeAPost(@PathVariable("profileIdentity") String profileIdentity,
                      @PathVariable("postIdentity") String postIdentity,
                      @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                      @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                      @RequestParam("reactionAuthorLastName") String reactionAuthorLastName);

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/haha")
    void hahaAPost(@PathVariable("profileIdentity") String profileIdentity,
                   @PathVariable("postIdentity") String postIdentity,
                   @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                   @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                   @RequestParam("reactionAuthorLastName") String reactionAuthorLastName);

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/angry")
    void angryAPost(@PathVariable("profileIdentity") String profileIdentity,
                    @PathVariable("postIdentity") String postIdentity,
                    @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                    @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                    @RequestParam("reactionAuthorLastName") String reactionAuthorLastName);

    @PostMapping("/profile/{profileIdentity}/comment/{commentIdentity}/like")
    void likeAComment(@PathVariable("profileIdentity") String profileIdentity,
                      @PathVariable("commentIdentity") String commentIdentity,
                      @RequestParam("commentAuthorIdentity") String commentAuthorIdentity,
                      @RequestParam("postIdentity") String postIdentity,
                      @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                      @RequestParam("reactionAuthorLastName") String reactionAuthorLastName);

    @PostMapping("/profile/{profileIdentity}/comment/{commentIdentity}/dislike")
    void dislikeAComment(@PathVariable("profileIdentity") String profileIdentity,
                         @PathVariable("commentIdentity") String commentIdentity,
                         @RequestParam("commentAuthorIdentity") String commentAuthorIdentity,
                         @RequestParam("postIdentity") String postIdentity,
                         @RequestParam("reactionAuthorFirstName") String reactionAuthorFirstName,
                         @RequestParam("reactionAuthorLastName") String reactionAuthorLastName);

    @GetMapping("/group/{groupIdentity}/posts-count")
    int retrieveGroupPostsCount(@PathVariable("groupIdentity") String groupIdentity);

    @GetMapping("/group/{groupIdentity}/members-count")
    int retrieveGroupMembersCount(@PathVariable("groupIdentity") String groupIdentity);

    @GetMapping("/group/{groupIdentity}")
    GroupRpGatewayService retrieveGroup(@PathVariable("groupIdentity") String groupIdentity);

    @GetMapping("/group/{identity}/posts")
    List<PostRpGatewayService> retrieveGroupsPostsByGroupIdentity(@PathVariable String identity);

    @DeleteMapping("/profile/{profileIdentity}/post/{postIdentity}")
    void deleteAPost(@PathVariable("profileIdentity") String profileIdentity,
                     @PathVariable("postIdentity") String postIdentity);

    @GetMapping("/post/{identity}")
    EditPostRpGatewayService retrievePostByPostIdentity(@PathVariable String identity);

    @PostMapping("/post")
    void updateAPost(@RequestBody EditPostGatewayRq editPostGatewayRq);
}
