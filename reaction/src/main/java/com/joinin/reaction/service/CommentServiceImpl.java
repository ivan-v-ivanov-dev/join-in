package com.joinin.reaction.service;

import com.join_in.common_models.CommentReactionsCountRpReactionService;
import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.Notification;
import com.joinin.reaction.mapper.CommentMapper;
import com.joinin.reaction.model.CommentReactionsCount;
import com.joinin.reaction.repository.CommentRepository;
import com.joinin.reaction.service.contract.CommentService;
import com.joinin.reaction.service.feign.PostServiceClient;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class CommentServiceImpl implements CommentService {

    private final CommentRepository commentRepository;
    private final CommentMapper commentMapper;
    private final PostServiceClient postServiceClient;
    private final KafkaTemplate<String, KafkaMessage> kafkaTemplate;

    @Value("${spring.kafka.topic.like-a-comment-notification}")
    private String likeACommentNotification;
    @Value("${spring.kafka.topic.dislike-a-comment-notification}")
    private String dislikeACommentNotification;

    @Override
    public List<CommentReactionsCountRpReactionService> retrieveCommentsReactionsCount(List<String> identities) {
        List<CommentReactionsCount> commentReactionsCounts = commentRepository.retrieveCommentReactionsCount(identities);
        log.info("Retrieve reaction counts for all comments. Identities: " + String.join(", ", identities));
        return commentReactionsCounts.stream().map(commentMapper::fromCommentReactionsCounttoCommentReactionsCountRpReactionService).toList();
    }

    @Override
    public int retrieveCommentsReactionsCountByProfileIdentity(String identity) {
        List<String> commentIdentities = postServiceClient.retrieveCommentIdentitiesByAuthor(identity);
        log.info("Retrieve comment identities for profile: " + identity);
        int commentsReactionsCount = commentRepository.retrieveCommentsReactionsCount(commentIdentities);
        log.info("Retrieve all comments reactions count for comments: " + String.join(", ", commentIdentities));
        return commentsReactionsCount;
    }

    @Override
    @Transactional
    public void likeAComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                             String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName) {
        commentRepository.deleteCommentReaction(profileIdentity, commentIdentity);
        commentRepository.likeAComment(profileIdentity, commentIdentity);
        log.info("User liked a comment. Profile identity: " + profileIdentity + ". Comment identity: " + commentIdentity);

        //send notification
        if (!profileIdentity.equals(commentAuthorIdentity)) {
            KafkaMessage likeACommentNotificationMessage = new Notification(profileIdentity, commentAuthorIdentity, postIdentity,
                    String.format("%s %s reacted with LIKE to your comment", reactionAuthorFirstName, reactionAuthorLastName));
            kafkaTemplate.send(likeACommentNotification, likeACommentNotificationMessage);
            log.info("Send like a comment notification");
        }
    }

    @Override
    @Transactional
    public void dislikeAComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                                String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName) {
        commentRepository.deleteCommentReaction(profileIdentity, commentIdentity);
        commentRepository.dislikeAComment(profileIdentity, commentIdentity);
        log.info("User disliked a comment. Profile identity: " + profileIdentity + ". Comment identity: " + commentIdentity);

        //send notification
        if (!profileIdentity.equals(commentAuthorIdentity)) {
            KafkaMessage dislikeACommentNotificationMessage = new Notification(profileIdentity, commentAuthorIdentity, postIdentity,
                    String.format("%s %s reacted with DISLIKE to your comment", reactionAuthorFirstName, reactionAuthorLastName));
            kafkaTemplate.send(dislikeACommentNotification, dislikeACommentNotificationMessage);
            log.info("Send dislike a comment notification");
        }
    }

    @Override
    public void deleteCommentReactions(List<String> commentIdentities) {
        if (commentIdentities == null || commentIdentities.isEmpty()) {
            return;
        }
        commentRepository.deleteCommentsWithReactions(commentIdentities);
        log.info("Remove all comments reactions");
    }
}
