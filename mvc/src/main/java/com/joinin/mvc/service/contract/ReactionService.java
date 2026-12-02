package com.joinin.mvc.service.contract;

public interface ReactionService {
    int retrieveReactionsCount(String identity);

    void likeAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                   String reactionAuthorFirstName, String reactionAuthorLastName);

    void dislikeAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                      String reactionAuthorFirstName, String reactionAuthorLastName);

    void hahaAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                   String reactionAuthorFirstName, String reactionAuthorLastName);

    void angryAPost(String profileIdentity, String postIdentity, String postAuthorIdentity,
                    String reactionAuthorFirstName, String reactionAuthorLastName);

    void likeComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                     String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName);

    void dislikeComment(String profileIdentity, String commentIdentity, String commentAuthorIdentity,
                        String postIdentity, String reactionAuthorFirstName, String reactionAuthorLastName);
}
