package com.joinin.notification.service.contract;

import com.join_in.common_models.NotificationRpNotificationService;

import java.util.List;

public interface NotificationService {
    void createCollection(String collection);

    List<NotificationRpNotificationService> retrieveProfileNotifications(String identity);

    void postACommentNotification(String commentAuthorIdentity, String postIdentity,
                                  String notificationMessage, String postAuthorIdentity);

    void reactAPostNotification(String reactToPostProfileIdentity, String postIdentity,
                                String notificationMessage, String postAuthorIdentity);

    void reactACommentNotification(String reactToCommentProfileIdentity, String postIdentity,
                                   String notificationMessage, String postAuthorIdentity);
}
