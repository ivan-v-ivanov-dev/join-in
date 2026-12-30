package com.joinin.post.service.listener;

import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.Comment;
import com.join_in.kafka_models.messages.DeletePost;
import com.join_in.kafka_models.messages.EditPost;
import com.join_in.kafka_models.messages.Post;
import com.joinin.post.service.contract.PostService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
@Slf4j
public class PostServiceListener {

    private final PostService postService;

    @KafkaListener(
            topics = "${spring.kafka.topic.post-a-post}",
            groupId = "${spring.kafka.group-id}")
    public void postAPost(KafkaMessage message) {
        Post newPost = (Post) message;
        log.info("New post message received from Gateway service. Profile identity: " + newPost.profileIdentity());
        postService.postAPost(newPost.profileIdentity(), newPost.groupIdentity(), newPost.content(),
                newPost.imageBytes(), newPost.youtubeUrl(),
                newPost.pollQuestion(), newPost.pollOptions());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.post-a-comment}",
            groupId = "${spring.kafka.group-id}")
    public void postAComment(KafkaMessage message) {
        Comment newComment = (Comment) message;
        log.info("New post comment message received from Gateway service. Profile identity: " + newComment.profileIdentity());
        postService.postAComment(newComment.profileIdentity(), newComment.postIdentity(), newComment.content(),
                newComment.postAuthorIdentity(), newComment.commentAuthorFirstName(), newComment.commentAuthorLastName());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.delete-a-post}",
            groupId = "${spring.kafka.group-id}")
    public void deleteAPost(KafkaMessage message) {
        DeletePost deleteAPost = (DeletePost) message;
        log.info("New delete a post message received from Gateway service. Post identity: " + deleteAPost.postIdentity());
        postService.deleteAPost(deleteAPost.profileIdentity(), deleteAPost.postIdentity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.edit-a-post}",
            groupId = "${spring.kafka.group-id}")
    public void editAPost(KafkaMessage message) {
        EditPost editPost = (EditPost) message;
        log.info("New edit a post message received from Gateway service. Post identity: " + editPost.postIdentity());
        postService.editAPost(editPost.postIdentity(),
                editPost.authorIdentity(),
                editPost.groupIdentity(),
                editPost.content(),
                editPost.image(),
                editPost.youtubeUrl(),
                editPost.pollQuestion(),
                editPost.pollOptions());
    }
}
