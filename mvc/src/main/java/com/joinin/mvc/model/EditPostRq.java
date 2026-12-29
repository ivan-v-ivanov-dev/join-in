package com.joinin.mvc.model;

import lombok.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.ArrayList;
import java.util.List;

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@ToString
public class EditPostRq {

    private String postIdentity;
    private String authorIdentity;
    private String groupIdentity;
    private String content;
    private MultipartFile image;
    private String youtubeUrl;
    private String pollQuestion;
    private List<EditPollOptionRq> pollOptions = new ArrayList<>();
}
