package com.joinin.gateway.service.contract;

import com.join_in.common_models.CommentGatewayRq;
import com.join_in.common_models.EditPostRpGatewayService;
import com.join_in.common_models.PostGatewayRq;
import com.join_in.common_models.PostRpGatewayService;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

public interface PostService {
    List<PostRpGatewayService> retrieveProfilePosts(String identity);

    int retrieveProfilePostsCount(String identity);

    int retrieveProfileCommentsCount(String identity);

    List<PostRpGatewayService> retrieveProfileFeedPosts(String identity);

    void postAPost(String identity, PostGatewayRq postGatewayRq);

    void postAComment(String profileIdentity, String postIdentity, CommentGatewayRq commentGatewayRq,
                      String postAuthorIdentity, String commentAuthorFirstName, String commentAuthorLastName);

    int retrieveGroupPostsCount(String groupIdentity);

    List<PostRpGatewayService> retrieveGroupsPostsByGroupIdentity(String identity);

    void deleteAPost(String profileIdentity, String postIdentity);

    EditPostRpGatewayService retrievePostByPostIdentity(String identity);
}
