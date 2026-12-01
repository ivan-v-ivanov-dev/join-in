package com.joinin.reaction.service.listener;

import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.CommentReaction;
import com.join_in.kafka_models.messages.NewRegisteredUserInfo;
import com.joinin.reaction.service.contract.CommentService;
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
            topics = "${spring.kafka.topic.like-a-comment}",
            groupId = "${spring.kafka.group-id}")
    public void likeAComment(KafkaMessage message) {
        CommentReaction commentReaction = (CommentReaction) message;
        log.info("New like a comment message received from Gateway service. Profile identity: " +
                commentReaction.profileIdentity() + ". Comment identity: " + commentReaction.commentIdentity());
        commentService.likeAComment(commentReaction.profileIdentity(), commentReaction.commentIdentity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.dislike-a-comment}",
            groupId = "${spring.kafka.group-id}")
    public void dislikeAComment(KafkaMessage message) {
        CommentReaction commentReaction = (CommentReaction) message;
        log.info("New dislike a comment message received from Gateway service. Profile identity: " +
                commentReaction.profileIdentity() + ". Comment identity: " + commentReaction.commentIdentity());
        commentService.dislikeAComment(commentReaction.profileIdentity(), commentReaction.commentIdentity());
    }
}
