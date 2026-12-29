package com.joinin.mvc.service.contract;

import com.joinin.mvc.model.*;
import org.jspecify.annotations.Nullable;

import java.util.List;

public interface PostService {
    List<Post> retrieveProfilePosts(String identity);

    int retrievePostsCount(String identity);

    int retrieveCommentsCount(String identity);

    List<Post> retrieveProfileFeedPosts(String identity);

    void post(String identity, PostRq postRq);

    void postAComment(String profileIdentity, String postIdentity, CommentRq commentRq,
                      String postAuthorIdentity, String commentAuthorFirstName, String commentAuthorLastName);

    int retrieveGroupPostsCount(String groupIdentity);

    List<Post> retrieveGroupsPostsByGroupIdentity(String groupIdentity);

    void deleteAPost(String profileIdentity, String postIdentity);

    EditPost retrievePostByPostIdentity(String identity);

    void updatePost(EditPostRq editPostRq);
}
