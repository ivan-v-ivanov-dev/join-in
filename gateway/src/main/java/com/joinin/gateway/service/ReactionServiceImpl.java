package com.joinin.gateway.service;

import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.CommentReaction;
import com.joinin.gateway.service.contract.ReactionService;
import com.joinin.gateway.service.feign.ReactionServiceClient;
import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;

@Service
@Slf4j
@AllArgsConstructor
public class ReactionServiceImpl implements ReactionService {

    private final ReactionServiceClient reactionServiceClient;
    private final KafkaTemplate<String, KafkaMessage> kafkaTemplate;

    @Value("${spring.kafka.topic.like-a-comment}")
    private String likeACommentTopic;
    @Value("${spring.kafka.topic.dislike-a-comment}")
    private String dislikeACommentTopic;

    @Override
    public int retrievePostsAndCommentsReactionsCount(String identity) {
        int postsReactionCount = reactionServiceClient.retrievePostsReactionsCount(identity);
        log.info("Retrieve posts reactions count: " + postsReactionCount);
        int commentsReactionCount = reactionServiceClient.retrieveCommentsReactionsCount(identity);
        log.info("Retrieve comments reactions count: " + commentsReactionCount);
        return postsReactionCount + commentsReactionCount;
    }

    @Override
    public void likeAComment(String profileIdentity, String commentIdentity) {
        KafkaMessage likeACommentMessage = new CommentReaction(profileIdentity, commentIdentity);
        kafkaTemplate.send(likeACommentTopic, likeACommentMessage);
        log.info("User liked a comment. Profile identity " + profileIdentity + ". Comment identity: " + commentIdentity);
    }

    @Override
    public void dislikeAComment(String profileIdentity, String commentIdentity) {
        KafkaMessage dislikeACommentMessage = new CommentReaction(profileIdentity, commentIdentity);
        kafkaTemplate.send(dislikeACommentTopic, dislikeACommentMessage);
        log.info("User disliked a comment. Profile identity " + profileIdentity + ". Comment identity: " + commentIdentity);
    }
}
