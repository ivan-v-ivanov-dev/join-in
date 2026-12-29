package com.joinin.gateway.service;

import com.join_in.common_models.*;
import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.Comment;
import com.join_in.kafka_models.messages.DeletePost;
import com.join_in.kafka_models.messages.EditPost;
import com.join_in.kafka_models.messages.Post;
import com.joinin.gateway.mapper.PostMapper;
import com.joinin.gateway.service.contract.PostService;
import com.joinin.gateway.service.feign.PostServiceClient;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class PostServiceImpl implements PostService {

    private final PostServiceClient postServiceClient;
    private final PostMapper postMapper;
    private final KafkaTemplate<String, KafkaMessage> kafkaTemplate;

    @Value("${spring.kafka.topic.post-a-post}")
    private String postAPostTopic;
    @Value("${spring.kafka.topic.post-a-comment}")
    private String postACommentTopic;
    @Value("${spring.kafka.topic.delete-a-post}")
    private String deleteAPostTopic;
    @Value("${spring.kafka.topic.edit-a-post}")
    private String editAPostTopic;

    @Override
    public List<PostRpGatewayService> retrieveProfilePosts(String identity) {
        List<PostRpPostService> posts = postServiceClient.retrievePostsByAuthor(identity);
        log.info("Retrieve profile posts: " + identity);
        return posts.stream()
                .map(postMapper::fromPostRpPostServicetoPostRpGatewayService)
                .toList();
    }

    @Override
    public List<PostRpGatewayService> retrieveProfileFeedPosts(String identity) {
        List<PostRpPostService> posts = postServiceClient.retrieveProfileFeedPosts(identity);
        log.info("Retrieve profile feed posts: " + identity);
        return posts.stream()
                .map(postMapper::fromPostRpPostServicetoPostRpGatewayService)
                .toList();
    }

    @Override
    public int retrieveProfilePostsCount(String identity) {
        int postsCount = postServiceClient.retrieveAuthorPostsCount(identity);
        log.info("Retrieve posts count for Profile: " + identity);
        return postsCount;
    }

    @Override
    public int retrieveProfileCommentsCount(String identity) {
        int commentsCount = postServiceClient.retrieveAuthorCommentsCount(identity);
        log.info("Retrieve comments count for Profile: " + identity);
        return commentsCount;
    }

    @Override
    public void postAPost(String identity, PostGatewayRq postGatewayRq) {
        KafkaMessage postMessage = new Post(identity, postGatewayRq.groupIdentity(), postGatewayRq.content(),
                postGatewayRq.imageBytes(), postGatewayRq.youtubeUrl(),
                postGatewayRq.pollQuestion(), postGatewayRq.pollOptions());
        kafkaTemplate.send(postAPostTopic, postMessage);
        log.info("Post a new post message sent to Post service. Profile identity: " + identity);
    }

    @Override
    public void postAComment(String profileIdentity, String postIdentity, CommentGatewayRq commentGatewayRq,
                             String postAuthorIdentity, String commentAuthorFirstName, String commentAuthorLastName) {
        KafkaMessage commentMessage = new Comment(profileIdentity, postIdentity, commentGatewayRq.content(),
                postAuthorIdentity, commentAuthorFirstName, commentAuthorLastName);
        kafkaTemplate.send(postACommentTopic, commentMessage);
        log.info("Post a new comment message sent to Post service. Profile identity: " + profileIdentity);
    }

    @Override
    public int retrieveGroupPostsCount(String groupIdentity) {
        int postsCount = postServiceClient.retrieveGroupPostsCount(groupIdentity);
        log.info("Retrieve group posts count. Group identity: " + groupIdentity);
        return postsCount;
    }

    @Override
    public List<PostRpGatewayService> retrieveGroupsPostsByGroupIdentity(String identity) {
        List<PostRpPostService> posts = postServiceClient.retrieveGroupsPostsByGroupIdentity(identity);
        log.info("Retrieve group posts: " + identity);
        return posts.stream()
                .map(postMapper::fromPostRpPostServicetoPostRpGatewayService)
                .toList();
    }

    @Override
    public void deleteAPost(String profileIdentity, String postIdentity) {
        KafkaMessage deleteAPostMessage = new DeletePost(profileIdentity, postIdentity);
        kafkaTemplate.send(deleteAPostTopic, deleteAPostMessage);
        log.info("Delete a post message sent to Post service: Post identity: " + postIdentity);
    }

    @Override
    public EditPostRpGatewayService retrievePostByPostIdentity(String identity) {
        EditPostRpPostService editPostRpPostService = postServiceClient.retrieveAPostByPostIdentity(identity);
        log.info("Retrieve a post by post identity from Post service. Post identity: " + editPostRpPostService.postIdentity());
        return postMapper.fromEditPostRpPostServicetoEditPostRpGatewayService(editPostRpPostService);
    }

    @Override
    public void updateAPost(EditPostGatewayRq editPostGatewayRq) {
        KafkaMessage updatePostMessage = new EditPost(editPostGatewayRq.postIdentity(),
                editPostGatewayRq.authorIdentity(),
                editPostGatewayRq.groupIdentity(),
                editPostGatewayRq.content(),
                editPostGatewayRq.image(),
                editPostGatewayRq.youtubeUrl(),
                editPostGatewayRq.pollQuestion(),
                editPostGatewayRq.pollOptions().stream().map(EditPollOptionsGatewayRq::optionText).toList());
        kafkaTemplate.send(editAPostTopic, updatePostMessage);
        log.info("Update a post message sent to Post service. Post identity: " + editPostGatewayRq.postIdentity());
    }
}
