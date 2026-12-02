package com.joinin.gateway.service.contract;

public interface ReactionService {
    int retrievePostsAndCommentsReactionsCount(String identity);

    void likeAPost(String profileIdentity, String postIdentityString, String postAuthorIdentity,
                   String reactionAuthorFirstName, String reactionAuthorLastName);

    void dislikeAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                      String reactionAuthorFirstName, String reactionAuthorLastName);

    void hahaAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                   String reactionAuthorFirstName, String reactionAuthorLastName);

    void angryAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                    String reactionAuthorFirstName, String reactionAuthorLastName);

    void likeAComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                      String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName);

    void dislikeAComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                         String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName);
}
