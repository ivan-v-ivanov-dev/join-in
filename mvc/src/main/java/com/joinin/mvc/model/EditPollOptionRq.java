package com.joinin.mvc.model;

import lombok.*;

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@ToString
public class EditPollOptionRq {
    private String optionIdentity;
    private String optionText;
}
