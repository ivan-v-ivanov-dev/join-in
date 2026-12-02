package com.joinin.notification.service.listener;

import com.join_in.kafka_models.KafkaMessage;
import com.join_in.kafka_models.messages.NewRegisteredUserInfo;
import com.join_in.kafka_models.messages.Notification;
import com.joinin.notification.service.contract.NotificationService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Service;

@Service
@Slf4j
@RequiredArgsConstructor
public class NotificationListener {

    private final NotificationService notificationService;

    @KafkaListener(
            topics = "${spring.kafka.topic.new-registered-user-info}",
            groupId = "${spring.kafka.group-id}")
    public void newRegisteredUser(KafkaMessage message) {
        NewRegisteredUserInfo newRegisteredUserInfo = (NewRegisteredUserInfo) message;
        log.info("New registered user message received from Identity service. User identity: " + newRegisteredUserInfo.identity());
        notificationService.createCollection(newRegisteredUserInfo.identity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.post-a-comment-notification}",
            groupId = "${spring.kafka.group-id}")
    public void postACommentNotification(KafkaMessage message) {
        Notification commentAPostNotification = (Notification) message;
        log.info("New comment a post message received from Post service");
        notificationService.postACommentNotification(commentAPostNotification.profileIdentity(), commentAPostNotification.postIdentity(),
                commentAPostNotification.notificationMessage(), commentAPostNotification.postAuthorIdentity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.like-a-post-notification}",
            groupId = "${spring.kafka.group-id}")
    public void likeAPostNotification(KafkaMessage message) {
        Notification likeAPostMessage = (Notification) message;
        log.info("New like a post message received from Reaction service");
        notificationService.reactAPostNotification(likeAPostMessage.profileIdentity(), likeAPostMessage.postIdentity(),
                likeAPostMessage.notificationMessage(), likeAPostMessage.postAuthorIdentity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.dislike-a-post-notification}",
            groupId = "${spring.kafka.group-id}")
    public void dislikeAPostNotification(KafkaMessage message) {
        Notification dislikeAPostMessage = (Notification) message;
        log.info("New dislike a post message received from Reaction service");
        notificationService.reactAPostNotification(dislikeAPostMessage.profileIdentity(), dislikeAPostMessage.postIdentity(),
                dislikeAPostMessage.notificationMessage(), dislikeAPostMessage.postAuthorIdentity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.haha-a-post-notification}",
            groupId = "${spring.kafka.group-id}")
    public void hahaAPostNotification(KafkaMessage message) {
        Notification hahaAPostMessage = (Notification) message;
        log.info("New haha a post message received from Reaction service");
        notificationService.reactAPostNotification(hahaAPostMessage.profileIdentity(), hahaAPostMessage.postIdentity(),
                hahaAPostMessage.notificationMessage(), hahaAPostMessage.postAuthorIdentity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.angry-a-post-notification}",
            groupId = "${spring.kafka.group-id}")
    public void angryAPostNotification(KafkaMessage message) {
        Notification angryAPostMessage = (Notification) message;
        log.info("New angry a post message received from Reaction service");
        notificationService.reactAPostNotification(angryAPostMessage.profileIdentity(), angryAPostMessage.postIdentity(),
                angryAPostMessage.notificationMessage(), angryAPostMessage.postAuthorIdentity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.like-a-comment-notification}",
            groupId = "${spring.kafka.group-id}")
    public void likeACommentNotification(KafkaMessage message) {
        Notification likeACommentNotificationMessage = (Notification) message;
        log.info("New like a comment message received from Reaction service");
        notificationService.reactACommentNotification(likeACommentNotificationMessage.profileIdentity(),
                likeACommentNotificationMessage.postIdentity(), likeACommentNotificationMessage.notificationMessage(),
                likeACommentNotificationMessage.postAuthorIdentity());
    }

    @KafkaListener(
            topics = "${spring.kafka.topic.dislike-a-comment-notification}",
            groupId = "${spring.kafka.group-id}")
    public void dislikeACommentNotification(KafkaMessage message) {
        Notification dislikeACommentNotificationMessage = (Notification) message;
        log.info("New dislike a comment message received from Reaction service");
        notificationService.reactACommentNotification(dislikeACommentNotificationMessage.profileIdentity(),
                dislikeACommentNotificationMessage.postIdentity(), dislikeACommentNotificationMessage.notificationMessage(),
                dislikeACommentNotificationMessage.postAuthorIdentity());
    }
}
