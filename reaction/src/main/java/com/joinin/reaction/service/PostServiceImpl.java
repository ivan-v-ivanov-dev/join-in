package com.joinin.reaction.service;

import com.join_in.common_models.PostReactionsCountRpReactionService;
import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.Notification;
import com.joinin.reaction.mapper.PostMapper;
import com.joinin.reaction.model.PostReactionsCount;
import com.joinin.reaction.repository.PostRepository;
import com.joinin.reaction.service.contract.PostService;
import com.joinin.reaction.service.feign.PostServiceClient;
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

    private final PostRepository postRepository;
    private final PostMapper postMapper;
    private final PostServiceClient postServiceClient;
    private final KafkaTemplate<String, KafkaMessage> kafkaTemplate;

    @Value("${spring.kafka.topic.like-a-post-notification}")
    private String likeAPostNotification;
    @Value("${spring.kafka.topic.dislike-a-post-notification}")
    private String dislikeAPostNotification;
    @Value("${spring.kafka.topic.haha-a-post-notification}")
    private String hahaAPostNotification;
    @Value("${spring.kafka.topic.angry-a-post-notification}")
    private String angryAPostNotification;

    @Override
    public List<PostReactionsCountRpReactionService> retrievePostReactionsCount(List<String> identities) {
        List<PostReactionsCount> postReactionsCounts = postRepository.retrievePostReactionsCount(identities);
        log.info("Retrieve reaction counts for all posts. Identities: " + String.join(", ", identities));
        return postReactionsCounts.stream().map(postMapper::fromPostReactionsCounttoPostReactionsCountRpReactionService).toList();
    }

    @Override
    public int retrievePostsReactionsCountByProfileIdentity(String identity) {
        List<String> postIdentities = postServiceClient.retrievePostIdentitiesByAuthor(identity);
        log.info("Retrieve post identities for profile: " + identity);
        int postsReactionsCount = postRepository.retrievePostsReactionsCount(postIdentities);
        log.info("Retrieve posts reactions count. Posts identities: " + String.join(", ", postIdentities));
        return postsReactionsCount;
    }

    @Override
    public void likeAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                          String reactionAuthorFirstName, String reactionAuthorLastName) {
        postRepository.deletePostReaction(profileIdentity, postIdentity);
        postRepository.likeAPost(profileIdentity, postIdentity);
        log.info("User " + profileIdentity + " liked a post. Post identity: " + postIdentity);

        //send notification
        if (!profileIdentity.equals(postAuthorIdentity)) {
            KafkaMessage likeAPostNotificationMessage = new Notification(profileIdentity, postAuthorIdentity, postIdentity,
                    String.format("%s %s reacted with LIKE to your publication", reactionAuthorFirstName, reactionAuthorLastName));
            kafkaTemplate.send(likeAPostNotification, likeAPostNotificationMessage);
            log.info("Send like a post notification");
        }
    }

    @Override
    public void dislikeAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                             String reactionAuthorFirstName, String reactionAuthorLastName) {
        postRepository.deletePostReaction(profileIdentity, postIdentity);
        postRepository.dislikeAPost(profileIdentity, postIdentity);
        log.info("User " + profileIdentity + " disliked a post. Post identity: " + postIdentity);

        //send notification
        if (!profileIdentity.equals(postAuthorIdentity)) {
            KafkaMessage dislikeAPostNotificationMessage = new Notification(profileIdentity, postAuthorIdentity, postIdentity,
                    String.format("%s %s reacted with DISLIKE to your publication", reactionAuthorFirstName, reactionAuthorLastName));
            kafkaTemplate.send(dislikeAPostNotification, dislikeAPostNotificationMessage);
            log.info("Send dislike a post notification");
        }
    }

    @Override
    public void hahaAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                          String reactionAuthorFirstName, String reactionAuthorLastName) {
        postRepository.deletePostReaction(profileIdentity, postIdentity);
        postRepository.hahaAPost(profileIdentity, postIdentity);
        log.info("User " + profileIdentity + " haha a post. Post identity: " + postIdentity);

        //send notification
        if (!profileIdentity.equals(postAuthorIdentity)) {
            KafkaMessage hahaAPostNotificationMessage = new Notification(profileIdentity, postAuthorIdentity, postIdentity,
                    String.format("%s %s reacted with HAHA to your publication", reactionAuthorFirstName, reactionAuthorLastName));
            kafkaTemplate.send(hahaAPostNotification, hahaAPostNotificationMessage);
            log.info("Send haha a post notification");
        }
    }

    @Override
    public void angryAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                           String reactionAuthorFirstName, String reactionAuthorLastName) {
        postRepository.deletePostReaction(profileIdentity, postIdentity);
        postRepository.angryAPost(profileIdentity, postIdentity);
        log.info("User " + profileIdentity + " angry a post. Post identity: " + postIdentity);

        //send notification
        if (!profileIdentity.equals(postAuthorIdentity)) {
            KafkaMessage angryAPostNotificationMessage = new Notification(profileIdentity, postAuthorIdentity, postIdentity,
                    String.format("%s %s reacted with ANGRY to your publication", reactionAuthorFirstName, reactionAuthorLastName));
            kafkaTemplate.send(angryAPostNotification, angryAPostNotificationMessage);
            log.info("Send angry a post notification");
        }
    }

    @Override
    public void deletePostReactions(String postIdentity) {
        postRepository.deletePostWithReactions(postIdentity);
        log.info("Delete post reactions. Post identity: " + postIdentity);
    }
}
