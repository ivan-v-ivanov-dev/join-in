package com.joinin.gateway.service;

import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.CommentReaction;
import com.join_in.kafka_models.messages.PostReaction;
import com.joinin.gateway.service.contract.ReactionService;
import com.joinin.gateway.service.feign.ReactionServiceClient;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;

@Service
@Slf4j
@RequiredArgsConstructor
public class ReactionServiceImpl implements ReactionService {

    private final ReactionServiceClient reactionServiceClient;
    private final KafkaTemplate<String, KafkaMessage> kafkaTemplate;

    @Value("${spring.kafka.topic.like-a-post}")
    private String likeAPostTopic;
    @Value("${spring.kafka.topic.dislike-a-post}")
    private String dislikeAPostTopic;
    @Value("${spring.kafka.topic.haha-a-post}")
    private String hahaAPostTopic;
    @Value("${spring.kafka.topic.angry-a-post}")
    private String angryAPostTopic;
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
    public void likeAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                          String reactionAuthorFirstName, String reactionAuthorLastName) {
        KafkaMessage likeAPostMessage = new PostReaction(profileIdentity, postIdentity, postAuthorIdentity,
                reactionAuthorFirstName, reactionAuthorLastName);
        kafkaTemplate.send(likeAPostTopic, likeAPostMessage);
        log.info("User liked a post. Profile identity " + profileIdentity + ". Post identity: " + postIdentity);
    }

    @Override
    public void dislikeAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                             String reactionAuthorFirstName, String reactionAuthorLastName) {
        KafkaMessage dislikeAPostMessage = new PostReaction(profileIdentity, postIdentity, postAuthorIdentity,
                reactionAuthorFirstName, reactionAuthorLastName);
        kafkaTemplate.send(dislikeAPostTopic, dislikeAPostMessage);
        log.info("User disliked a post. Profile identity " + profileIdentity + ". Post identity: " + postIdentity);
    }

    @Override
    public void hahaAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                          String reactionAuthorFirstName, String reactionAuthorLastName) {
        KafkaMessage hahaAPostMessage = new PostReaction(profileIdentity, postIdentity, postAuthorIdentity,
                reactionAuthorFirstName, reactionAuthorLastName);
        kafkaTemplate.send(hahaAPostTopic, hahaAPostMessage);
        log.info("User haha a post. Profile identity " + profileIdentity + ". Post identity: " + postIdentity);
    }

    @Override
    public void angryAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                           String reactionAuthorFirstName, String reactionAuthorLastName) {
        KafkaMessage angryAPostMessage = new PostReaction(profileIdentity, postIdentity, postAuthorIdentity,
                reactionAuthorFirstName, reactionAuthorLastName);
        kafkaTemplate.send(angryAPostTopic, angryAPostMessage);
        log.info("User angry a post. Profile identity " + profileIdentity + ". Post identity: " + postIdentity);
    }

    @Override
    public void likeAComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                             String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName) {
        KafkaMessage likeACommentMessage = new CommentReaction(profileIdentity, commentIdentity, commentAuthorIdentity,
                postIdentity, reactionAuthorFirstName, reactionAuthorLastName);
        kafkaTemplate.send(likeACommentTopic, likeACommentMessage);
        log.info("User liked a comment. Profile identity " + profileIdentity + ". Comment identity: " + commentIdentity);
    }

    @Override
    public void dislikeAComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                                String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName) {
        KafkaMessage dislikeACommentMessage = new CommentReaction(profileIdentity, commentIdentity, commentAuthorIdentity,
                postIdentity, reactionAuthorFirstName, reactionAuthorLastName);
        kafkaTemplate.send(dislikeACommentTopic, dislikeACommentMessage);
        log.info("User disliked a comment. Profile identity " + profileIdentity + ". Comment identity: " + commentIdentity);
    }
}
