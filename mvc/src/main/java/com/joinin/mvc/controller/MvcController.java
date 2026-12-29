package com.joinin.mvc.controller;

import com.joinin.mvc.model.*;
import com.joinin.mvc.service.contract.*;
import feign.FeignException;
import jakarta.validation.Valid;
import lombok.AllArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.multipart.MultipartFile;

@Controller
@AllArgsConstructor
public class MvcController {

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

    @GetMapping("/")
    public String login() {
        return "login";
    }

    @GetMapping("/register")
    public String register(Model model) {
        model.addAttribute("register", new RegisterRq());
        return "register";
    }

    @PostMapping("/register")
    public String registerUser(@Valid @ModelAttribute("register") RegisterRq registerRq,
                               BindingResult errors, Model model) {
        if (errors.hasErrors()) {
            return "register";
        }

        try {
            boolean isEmailUnique = identityService.isEmailUnique(registerRq.getEmail());

            if (!isEmailUnique) {
                model.addAttribute("error", "Email already exists");
                return "error";
            }

            identityService.register(registerRq);
            return "redirect:/";
        } catch (FeignException exception) {
            model.addAttribute("error", exception.getMessage());
            return "error";
        }
    }

    @GetMapping("/profile/{identity}")
    public String profile(@PathVariable("identity") String identity, Model model) {
        try {
            model.addAttribute("profileImage", mediaService.retrieveProfileImage(identity));
            model.addAttribute("backgroundImage", mediaService.retrieveProfileBackgroundImage(identity));
            model.addAttribute("albumImages", mediaService.retrieveProfileAlbumImages(identity));
            model.addAttribute("profile", profileService.retrieveProfileByIdentity(identity));
            model.addAttribute("friends", relationshipService.retrieveFriends(identity));
            model.addAttribute("posts", postService.retrieveProfilePosts(identity));
            model.addAttribute("groups", groupService.retrieveProfileJoinedGroups(identity));
            model.addAttribute("friendshipRequests", relationshipService.retrieveFriendshipRequests(identity));
            model.addAttribute("postsCount", postService.retrievePostsCount(identity));
            model.addAttribute("commentsCount", postService.retrieveCommentsCount(identity));
            model.addAttribute("reactionsCount", reactionService.retrieveReactionsCount(identity));
            model.addAttribute("friendsCount", relationshipService.retrieveFriendsCount(identity));
            model.addAttribute("searchKeywords", searchService.retrieveProfileSearchKeywords(identity));
            model.addAttribute("notifications", notificationService.retrieveProfileNotifications(identity));
            model.addAttribute("familyMembers", relationshipService.retrieveProfileFamilyMembers(identity));
            model.addAttribute("conversations", messageService.retrieveConversations(identity));
            model.addAttribute("onlineStatus", messageService.retrieveProfileOnlineStatus(identity));
            return "profile";
        } catch (ResourceAccessException | FeignException exception) {
            model.addAttribute("error", exception.getMessage());
            return "error";
        }
    }

    @GetMapping("/profile/{identity}/feed")
    public String feed(@PathVariable("identity") String identity, Model model) {
        try {
            model.addAttribute("profileIdentity", identity);
            model.addAttribute("profileNames", profileService.retrieveProfileNames(identity));
            model.addAttribute("profileImage", mediaService.retrieveProfileImage(identity));
            model.addAttribute("searchKeywords", searchService.retrieveProfileSearchKeywords(identity));
            model.addAttribute("friends", relationshipService.retrieveFriends(identity));
            model.addAttribute("friendshipRequests", relationshipService.retrieveFriendshipRequests(identity));
            model.addAttribute("notifications", notificationService.retrieveProfileNotifications(identity));
            model.addAttribute("onlineStatus", messageService.retrieveProfileOnlineStatus(identity));
            model.addAttribute("conversations", messageService.retrieveConversations(identity));
            model.addAttribute("friendSuggestions", relationshipService.retrieveFriendSuggestions(identity));
            model.addAttribute("suggestedGroups", groupService.retrieveProfileSuggestedGroups(identity));
            model.addAttribute("posts", postService.retrieveProfileFeedPosts(identity));
            return "feed";
        } catch (ResourceAccessException | FeignException exception) {
            model.addAttribute("error", exception.getMessage());
            return "error";
        }
    }

    @GetMapping("/profile/{identity}/edit")
    public String editProfile(@PathVariable("identity") String identity, Model model) {
        try {
            model.addAttribute("profileIdentity", identity);
            model.addAttribute("profileNames", profileService.retrieveProfileNames(identity));
            model.addAttribute("profileImage", mediaService.retrieveProfileImage(identity));
            model.addAttribute("searchKeywords", searchService.retrieveProfileSearchKeywords(identity));
            model.addAttribute("friends", relationshipService.retrieveFriends(identity));
            model.addAttribute("friendshipRequests", relationshipService.retrieveFriendshipRequests(identity));
            model.addAttribute("notifications", notificationService.retrieveProfileNotifications(identity));
            model.addAttribute("conversations", messageService.retrieveConversations(identity));
            model.addAttribute("editProfile", profileService.retrieveEditProfileRequest(identity));
            return "edit-profile";
        } catch (ResourceAccessException | FeignException exception) {
            model.addAttribute("error", exception.getMessage());
            return "error";
        }
    }

    @PostMapping("/profile/{identity}/edit")
    public String editProfile(@PathVariable("identity") String identity, @ModelAttribute("editProfile") EditProfileRq editProfileRq) {
        profileService.editProfile(identity, editProfileRq);
        return "redirect:/profile/" + identity;
    }

    @PostMapping("/profile/{identity}/online")
    public String updateProfileOnlineStatus(@PathVariable("identity") String identity) {
        messageService.updateProfileOnlineStatus(identity);
        return "redirect:/profile/" + identity;
    }

    @PostMapping("/profile/{identity}/offline")
    public String setProfileOfflineStatus(@PathVariable("identity") String identity) {
        messageService.updateProfileOfflineStatus(identity);
        return "redirect:/profile/" + identity;
    }

    @PostMapping("/profile/{identity}/update/profile/image")
    public String updateProfileImage(@PathVariable("identity") String identity, @RequestParam("profileImage") MultipartFile profileImage) {
        mediaService.updateProfileImage(identity, profileImage);
        return "redirect:/profile/" + identity;
    }

    @PostMapping("/profile/{identity}/update/background/image")
    public String updateBackgroundImage(@PathVariable("identity") String identity, @RequestParam("backgroundImage") MultipartFile backgroundImage) {
        mediaService.updateBackgroundImage(identity, backgroundImage);
        return "redirect:/profile/" + identity;
    }

    @PostMapping("/profile/{identity}/upload/album/image")
    public String uploadAlbumImage(@PathVariable("identity") String identity, @RequestParam("albumImage") MultipartFile albumImage) {
        mediaService.uploadAlbumImage(identity, albumImage);
        return "redirect:/profile/" + identity;
    }

    @PostMapping("/profile/{profileIdentity}/friend/{friendIdentity}/unfriend")
    public String unfriend(@PathVariable String profileIdentity, @PathVariable String friendIdentity) {
        relationshipService.unfriend(profileIdentity, friendIdentity);
        return "redirect:/profile/" + profileIdentity;
    }

    @PostMapping(value = "/profile/{identity}/post", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public String postAPost(@PathVariable("identity") String identity, @ModelAttribute PostRq postRq,
                            @RequestParam(value = "redirectTo", defaultValue = "profile") String redirectTo) {
        postService.post(identity, postRq);
        return "feed".equals(redirectTo) ?
                "redirect:/profile/" + identity + "/feed" :
                "group".equals(redirectTo) ?
                        "redirect:/profile/" + identity + "/group/" + postRq.getGroupIdentity() :
                        "redirect:/profile/" + identity;
    }

    @DeleteMapping("/profile/{identity}/post/{postIdentity}")
    public String deleteAPost(@PathVariable("identity") String identity,
                              @PathVariable("postIdentity") String postIdentity,
                              @RequestParam(value = "groupIdentity", required = false) String groupIdentity,
                              @RequestParam(value = "redirectTo", defaultValue = "profile") String redirectTo) {
        postService.deleteAPost(identity, postIdentity);
        return "profile".equals(redirectTo) ?
                "redirect:/profile/" + identity :
                "group".equals(redirectTo) ?
                        "redirect:/profile/" + identity + "/group/" + groupIdentity :
                        "redirect:/profile/" + identity + "feed";
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/comment")
    public String commentPost(@PathVariable String profileIdentity,
                              @PathVariable String postIdentity,
                              @Valid @ModelAttribute CommentRq commentRq,
                              BindingResult errors,
                              @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                              @RequestParam("commentAuthorNames") String commentAuthorNames,
                              @RequestParam(value = "groupIdentity", required = false) String groupIdentity,
                              @RequestParam(value = "redirectTo", defaultValue = "profile") String redirectTo) {
        if (!errors.hasErrors()) {
            String[] names = commentAuthorNames.trim().split("\\s+", 2);
            String commentAuthorFirstName = names[0];
            String commentAuthorLastName = names.length > 1 ? names[1] : "";
            postService.postAComment(profileIdentity, postIdentity, commentRq,
                    postAuthorIdentity, commentAuthorFirstName, commentAuthorLastName);
        }
        return "feed".equals(redirectTo) ?
                "redirect:/profile/" + profileIdentity + "/feed" :
                "group".equals(redirectTo) ?
                        "redirect:/profile/" + profileIdentity + "/group/" + groupIdentity :
                        "redirect:/profile/" + profileIdentity;
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/like")
    public String likePost(@PathVariable String profileIdentity,
                           @PathVariable String postIdentity,
                           @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                           @RequestParam("reactionAuthorNames") String reactionAuthorNames,
                           @RequestParam(value = "groupIdentity", required = false) String groupIdentity,
                           @RequestParam(value = "redirectTo", defaultValue = "profile") String redirectTo) {
        String[] names = reactionAuthorNames.trim().split("\\s+", 2);
        reactionService.likeAPost(profileIdentity, postIdentity, postAuthorIdentity, names[0], names[1]);
        return "feed".equals(redirectTo) ?
                "redirect:/profile/" + profileIdentity + "/feed" :
                "group".equals(redirectTo) ?
                        "redirect:/profile/" + profileIdentity + "/group/" + groupIdentity :
                        "redirect:/profile/" + profileIdentity;
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/dislike")
    public String dislikePost(@PathVariable String profileIdentity,
                              @PathVariable String postIdentity,
                              @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                              @RequestParam("reactionAuthorNames") String reactionAuthorNames,
                              @RequestParam(value = "groupIdentity", required = false) String groupIdentity,
                              @RequestParam(value = "redirectTo", defaultValue = "profile") String redirectTo) {
        String[] names = reactionAuthorNames.trim().split("\\s+", 2);
        reactionService.dislikeAPost(profileIdentity, postIdentity, postAuthorIdentity, names[0], names[1]);
        return "feed".equals(redirectTo) ?
                "redirect:/profile/" + profileIdentity + "/feed" :
                "group".equals(redirectTo) ?
                        "redirect:/profile/" + profileIdentity + "/group/" + groupIdentity :
                        "redirect:/profile/" + profileIdentity;
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/haha")
    public String hahaPost(@PathVariable String profileIdentity,
                           @PathVariable String postIdentity,
                           @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                           @RequestParam("reactionAuthorNames") String reactionAuthorNames,
                           @RequestParam(value = "groupIdentity", required = false) String groupIdentity,
                           @RequestParam(value = "redirectTo", defaultValue = "profile") String redirectTo) {
        String[] names = reactionAuthorNames.trim().split("\\s+", 2);
        reactionService.hahaAPost(profileIdentity, postIdentity, postAuthorIdentity, names[0], names[1]);
        return "feed".equals(redirectTo) ?
                "redirect:/profile/" + profileIdentity + "/feed" :
                "group".equals(redirectTo) ?
                        "redirect:/profile/" + profileIdentity + "/group/" + groupIdentity :
                        "redirect:/profile/" + profileIdentity;
    }

    @PostMapping("/profile/{profileIdentity}/post/{postIdentity}/angry")
    public String angryPost(@PathVariable String profileIdentity,
                            @PathVariable String postIdentity,
                            @RequestParam("postAuthorIdentity") String postAuthorIdentity,
                            @RequestParam("reactionAuthorNames") String reactionAuthorNames,
                            @RequestParam(value = "groupIdentity", required = false) String groupIdentity,
                            @RequestParam(value = "redirectTo", defaultValue = "profile") String redirectTo) {
        String[] names = reactionAuthorNames.trim().split("\\s+", 2);
        reactionService.angryAPost(profileIdentity, postIdentity, postAuthorIdentity, names[0], names[1]);
        return "feed".equals(redirectTo) ?
                "redirect:/profile/" + profileIdentity + "/feed" :
                "group".equals(redirectTo) ?
                        "redirect:/profile/" + profileIdentity + "/group/" + groupIdentity :
                        "redirect:/profile/" + profileIdentity;
    }

    @PostMapping("/profile/{profileIdentity}/comment/{commentIdentity}/like")
    public String likeComment(@PathVariable String profileIdentity,
                              @PathVariable String commentIdentity,
                              @RequestParam("commentAuthorIdentity") String commentAuthorIdentity,
                              @RequestParam("postIdentity") String postIdentity,
                              @RequestParam("reactionAuthorNames") String reactionAuthorNames,
                              @RequestParam(value = "groupIdentity", required = false) String groupIdentity,
                              @RequestParam(value = "redirectTo", defaultValue = "profile") String redirectTo) {
        String[] names = reactionAuthorNames.trim().split("\\s+", 2);
        reactionService.likeComment(profileIdentity, commentIdentity, commentAuthorIdentity,
                postIdentity, names[0], names[1]);
        return "feed".equals(redirectTo) ?
                "redirect:/profile/" + profileIdentity + "/feed" :
                "group".equals(redirectTo) ?
                        "redirect:/profile/" + profileIdentity + "/group/" + groupIdentity :
                        "redirect:/profile/" + profileIdentity;
    }

    @PostMapping("/profile/{profileIdentity}/comment/{commentIdentity}/dislike")
    public String dislikeComment(@PathVariable String profileIdentity,
                                 @PathVariable String commentIdentity,
                                 @RequestParam("commentAuthorIdentity") String commentAuthorIdentity,
                                 @RequestParam("postIdentity") String postIdentity,
                                 @RequestParam("reactionAuthorNames") String reactionAuthorNames,
                                 @RequestParam(value = "groupIdentity", required = false) String groupIdentity,
                                 @RequestParam(value = "redirectTo", defaultValue = "profile") String redirectTo) {
        String[] names = reactionAuthorNames.trim().split("\\s+", 2);
        reactionService.dislikeComment(profileIdentity, commentIdentity, commentAuthorIdentity,
                postIdentity, names[0], names[1]);
        return "feed".equals(redirectTo) ?
                "redirect:/profile/" + profileIdentity + "/feed" :
                "group".equals(redirectTo) ?
                        "redirect:/profile/" + profileIdentity + "/group/" + groupIdentity :
                        "redirect:/profile/" + profileIdentity;
    }

    @GetMapping("/profile/{identity}/group/{groupIdentity}")
    public String retrieveSingleGroup(@PathVariable("identity") String identity,
                                      @PathVariable("groupIdentity") String groupIdentity, Model model) {
        try {
            model.addAttribute("profileIdentity", identity);
            model.addAttribute("profileNames", profileService.retrieveProfileNames(identity));
            model.addAttribute("profileImage", mediaService.retrieveProfileImage(identity));
            model.addAttribute("searchKeywords", searchService.retrieveProfileSearchKeywords(identity));
            model.addAttribute("friends", relationshipService.retrieveFriends(identity));
            model.addAttribute("friendshipRequests", relationshipService.retrieveFriendshipRequests(identity));
            model.addAttribute("notifications", notificationService.retrieveProfileNotifications(identity));
            model.addAttribute("onlineStatus", messageService.retrieveProfileOnlineStatus(identity));
            model.addAttribute("conversations", messageService.retrieveConversations(identity));
            model.addAttribute("group", groupService.retrieveGroup(groupIdentity));
            model.addAttribute("groupsPostsCount", postService.retrieveGroupPostsCount(groupIdentity));
            model.addAttribute("groupsMembersCount", groupService.retrieveGroupMembersCount(groupIdentity));
            model.addAttribute("posts", postService.retrieveGroupsPostsByGroupIdentity(groupIdentity));
            return "single-group";
        } catch (ResourceAccessException | FeignException exception) {
            model.addAttribute("error", exception.getMessage());
            return "error";
        }
    }

    @GetMapping("/post/{identity}")
    public String retrieveAPost(@PathVariable("identity") String identity,
                                Model model) {
        try {
            model.addAttribute("post", postService.retrievePostByPostIdentity(identity));
            return "edit-post";
        } catch (ResourceAccessException | FeignException exception) {
            model.addAttribute("error", exception.getMessage());
            return "error";
        }
    }

    @PostMapping(value = "/post", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public String updateAPost(@ModelAttribute EditPostRq editPostRq) {
        postService.updatePost(editPostRq);
        return "redirect:/profile/" + editPostRq.getAuthorIdentity();
    }

    @GetMapping("/health")
    public String health() {
        return "edit-profile";
    }
}
