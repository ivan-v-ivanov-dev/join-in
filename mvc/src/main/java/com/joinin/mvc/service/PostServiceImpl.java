package com.joinin.mvc.service;

import com.join_in.common_models.PostRpGatewayService;
import com.joinin.mvc.mappers.PostMapper;
import com.joinin.mvc.model.CommentRq;
import com.joinin.mvc.model.Post;
import com.joinin.mvc.model.PostRq;
import com.joinin.mvc.service.contract.PostService;
import com.joinin.mvc.service.feign.GatewayClient;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class PostServiceImpl implements PostService {

    private final GatewayClient gatewayClient;
    private final PostMapper postMapper;

    @Override
    public List<Post> retrieveProfilePosts(String identity) {
        List<PostRpGatewayService> postRpGatewayServices = gatewayClient.retrieveProfilePosts(identity);
        log.info("Retrieve profile posts from API Gateway. Profile: " + identity);
        return postRpGatewayServices.stream()
                .map(postMapper::fromPostRpGatewayServicetoPost)
                .toList();
    }

    @Override
    public List<Post> retrieveProfileFeedPosts(String identity) {
        List<PostRpGatewayService> postRpGatewayServices = gatewayClient.retrieveProfileFeedPosts(identity);
        log.info("Retrieve profile feed posts from API Gateway. Profile: " + identity);
        return postRpGatewayServices.stream()
                .map(postMapper::fromPostRpGatewayServicetoPost)
                .toList();
    }

    @Override
    public int retrievePostsCount(String identity) {
        int postsCount = gatewayClient.retrieveProfilePostsCount(identity);
        log.info("Retrieve posts count for profile: " + identity);
        return postsCount;
    }

    @Override
    public int retrieveCommentsCount(String identity) {
        int commentsCount = gatewayClient.retrieveProfileCommentsCount(identity);
        log.info("Retrieve comments count for profile: " + identity);
        return commentsCount;
    }

    @Override
    public void post(String identity, PostRq postRq) {
        gatewayClient.postAPost(identity, postMapper.fromPostRqToPostGatewayRq(postRq));
        log.info("Send a post to Gateway Service. Profile identity: " + identity);
    }

    @Override
    public void postAComment(String profileIdentity, String postIdentity, CommentRq commentRq,
                             String postAuthorIdentity, String commentAuthorFirstName, String commentAuthorLastName) {
        gatewayClient.postAComment(profileIdentity, postIdentity, postMapper.fromCommentRqToCommentGatewayRq(commentRq),
                postAuthorIdentity, commentAuthorFirstName, commentAuthorLastName);
        log.info("Send a post comment to Gateway Service. Profile identity: " + profileIdentity);
    }

    @Override
    public int retrieveGroupPostsCount(String groupIdentity) {
        int postsCount = gatewayClient.retrieveGroupPostsCount(groupIdentity);
        log.info("Retrieve groups posts count. Group identity: " + groupIdentity);
        return postsCount;
    }

    @Override
    public List<Post> retrieveGroupsPostsByGroupIdentity(String groupIdentity) {
        List<PostRpGatewayService> postRpGatewayServices = gatewayClient.retrieveGroupsPostsByGroupIdentity(groupIdentity);
        log.info("Retrieve group posts from API Gateway. Group identity: " + groupIdentity);
        return postRpGatewayServices.stream()
                .map(postMapper::fromPostRpGatewayServicetoPost)
                .toList();
    }

    @Override
    public void deleteAPost(String profileIdentity, String postIdentity, String groupIdentity) {
        gatewayClient.deleteAPost(profileIdentity, postIdentity, groupIdentity);
        log.info("Delete a post: Post identity: " + postIdentity);
    }
}
