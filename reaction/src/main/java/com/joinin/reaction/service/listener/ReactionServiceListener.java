package com.joinin.reaction.service.listener;

import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.CommentReaction;
import com.join_in.kafka_models.messages.DeletePostAndCommentReactions;
import com.join_in.kafka_models.messages.NewRegisteredUserInfo;
import com.join_in.kafka_models.messages.PostReaction;
import com.joinin.reaction.service.contract.CommentService;
import com.joinin.reaction.service.contract.PostService;
import com.joinin.reaction.service.contract.ProfileService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Service;

@Service
@Slf4j
@RequiredArgsConstructor
public class ReactionServiceListener {

    private final ProfileService profileService;
    private final PostService postService;
    private final CommentService commentService;

    @KafkaListener(
            topics = "${spring.kafka.topic.new-registered-user-info}",
            groupId = "${spring.kafka.group-id}")
    public void newRegisteredUser(KafkaMessage message) {
        NewRegisteredUserInfo newRegisteredUserInfo = (NewRegisteredUserInfo) message;
        log.info("New registered user message received from Identity service. Profile identity: " + newRegisteredUserInfo.identity());
        profileService.saveProfile(newRegisteredUserInfo.identity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.like-a-post}",
            groupId = "${spring.kafka.group-id}")
    public void likeAPost(KafkaMessage message) {
        PostReaction likePostReaction = (PostReaction) message;
        log.info("New like a post message received from Gateway service. Profile identity: " +
                likePostReaction.profileIdentity() + ". Post identity: " + likePostReaction.postIdentity());
        postService.likeAPost(likePostReaction.profileIdentity(), likePostReaction.postIdentity(),
                likePostReaction.postAuthorIdentity(), likePostReaction.reactionAuthorFirstName(),
                likePostReaction.reactionAuthorLastName());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.dislike-a-post}",
            groupId = "${spring.kafka.group-id}")
    public void dislikeAPost(KafkaMessage message) {
        PostReaction dislikePostReaction = (PostReaction) message;
        log.info("New dislike a post message received from Gateway service. Profile identity: " +
                dislikePostReaction.profileIdentity() + ". Post identity: " + dislikePostReaction.postIdentity());
        postService.dislikeAPost(dislikePostReaction.profileIdentity(), dislikePostReaction.postIdentity(),
                dislikePostReaction.postAuthorIdentity(), dislikePostReaction.reactionAuthorFirstName(),
                dislikePostReaction.reactionAuthorLastName());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.haha-a-post}",
            groupId = "${spring.kafka.group-id}")
    public void hahaAPost(KafkaMessage message) {
        PostReaction hahaPostReaction = (PostReaction) message;
        log.info("New haha a post message received from Gateway service. Profile identity: " +
                hahaPostReaction.profileIdentity() + ". Post identity: " + hahaPostReaction.postIdentity());
        postService.hahaAPost(hahaPostReaction.profileIdentity(), hahaPostReaction.postIdentity(),
                hahaPostReaction.postAuthorIdentity(), hahaPostReaction.reactionAuthorFirstName(),
                hahaPostReaction.reactionAuthorLastName());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.angry-a-post}",
            groupId = "${spring.kafka.group-id}")
    public void angryAPost(KafkaMessage message) {
        PostReaction angryPostReaction = (PostReaction) message;
        log.info("New angry a post message received from Gateway service. Profile identity: " +
                angryPostReaction.profileIdentity() + ". Post identity: " + angryPostReaction.postIdentity());
        postService.angryAPost(angryPostReaction.profileIdentity(), angryPostReaction.postIdentity(),
                angryPostReaction.postAuthorIdentity(), angryPostReaction.reactionAuthorFirstName(),
                angryPostReaction.reactionAuthorLastName());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.like-a-comment}",
            groupId = "${spring.kafka.group-id}")
    public void likeAComment(KafkaMessage message) {
        CommentReaction commentReaction = (CommentReaction) message;
        log.info("New like a comment message received from Gateway service. Profile identity: " +
                commentReaction.profileIdentity() + ". Comment identity: " + commentReaction.commentIdentity());
        commentService.likeAComment(commentReaction.profileIdentity(), commentReaction.commentIdentity(),
                commentReaction.commentAuthorIdentity(), commentReaction.postIdentity(),
                commentReaction.reactionAuthorFirstName(),commentReaction.reactionAuthorLastName());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.dislike-a-comment}",
            groupId = "${spring.kafka.group-id}")
    public void dislikeAComment(KafkaMessage message) {
        CommentReaction commentReaction = (CommentReaction) message;
        log.info("New dislike a comment message received from Gateway service. Profile identity: " +
                commentReaction.profileIdentity() + ". Comment identity: " + commentReaction.commentIdentity());
        commentService.dislikeAComment(commentReaction.profileIdentity(), commentReaction.commentIdentity(),
                commentReaction.commentAuthorIdentity(), commentReaction.postIdentity(),
                commentReaction.reactionAuthorFirstName(),commentReaction.reactionAuthorLastName());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.delete-post-and-comment-reactions}",
            groupId = "${spring.kafka.group-id}")
    public void deletePostAndCommentsReaction(KafkaMessage message) {
        DeletePostAndCommentReactions deletePostAndCommentReactionsMessage = (DeletePostAndCommentReactions) message;
        log.info("New delete post and comments reactions message received from Post service. Post identity: " +
                deletePostAndCommentReactionsMessage.postIdentity());
        commentService.deleteCommentReactions(deletePostAndCommentReactionsMessage.commentIdentities());
        postService.deletePostReactions(deletePostAndCommentReactionsMessage.postIdentity());
    }
}
