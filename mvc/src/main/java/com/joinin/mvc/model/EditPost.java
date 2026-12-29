package com.joinin.mvc.model;

import lombok.*;

import java.util.ArrayList;
import java.util.List;

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@ToString
public class EditPost {
    private String postIdentity;
    private String authorIdentity;
    private String groupIdentity;
    private String content;
    private boolean hasText;
    private boolean hasImage;
    private boolean hasVideo;
    private boolean poll;
    private String image;
    private String youtubeUrl;
    private String pollQuestion;
    private List<EditPollOption> pollOptions = new ArrayList<>();
}