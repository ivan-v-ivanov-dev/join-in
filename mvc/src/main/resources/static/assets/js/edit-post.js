document.addEventListener('DOMContentLoaded', () => {
    const pollOptions = document.getElementById('editPollOptions');
    const isPoll = pollOptions !== null;

    if (isPoll) {
        setUpPollOptions(pollOptions);
        lockContent();
    }

    setUpImageAndVideo(isPoll);
});

// Add and remove poll options
function setUpPollOptions(container) {
    const renumber = () => {
        container.querySelectorAll('.edit-poll-row').forEach((row, index) => {
            row.querySelector('.option-number').textContent = index + 1;
            row.querySelector('.option-identity').name = `pollOptions[${index}].optionIdentity`;
            row.querySelector('.option-text').name = `pollOptions[${index}].optionText`;
        });
    };

    document.getElementById('addEditPollOption').addEventListener('click', () => {
        const row = document.createElement('div');
        row.className = 'input-group mb-2 edit-poll-row';
        row.innerHTML = `
            <span class="input-group-text option-number"></span>
            <input type="hidden" class="option-identity" value="">
            <input type="text" class="form-control option-text" placeholder="New option">
            <button type="button" class="btn btn-outline-danger remove-new-option">Remove</button>`;

        container.appendChild(row);
        renumber();
        row.querySelector('.option-text').focus();
    });

    container.addEventListener('click', event => {
        const removeButton = event.target.closest('.remove-new-option');

        if (removeButton) {
            removeButton.closest('.edit-poll-row').remove();
            renumber();
        }
    });
}

// A poll can't have text
function lockContent() {
    const content = document.getElementById('postContent');

    if (content && !content.value.trim()) {
        content.readOnly = true;
        content.classList.add('bg-light');
        content.placeholder = "A poll post can't have text";
    }
}

// Picture posts can't get a video, video posts can't get an image, polls can't have either
function setUpImageAndVideo(isPoll) {
    const image = document.getElementById('imageInput');
    const video = document.getElementById('youtubeInput');

    if (!image || !video) {
        return;
    }

    // What the post already has when the page opens
    const hasSavedImage = image.form.querySelector('img[alt="post-image"]') !== null;
    const hasSavedVideo = video.value.trim() !== '';

    const removeButton = createRemoveImageButton(image);

    const update = () => {
        const hasNewImage = image.files.length > 0;
        const hasVideo = video.value.trim() !== '';

        lockImage(image, isPoll || (!hasSavedImage && (hasSavedVideo || hasVideo)));
        lockVideo(video, !hasSavedVideo && (isPoll || hasSavedImage || hasNewImage));

        removeButton.hidden = !hasNewImage;
    };

    removeButton.addEventListener('click', () => {
        image.value = '';
        update();
    });

    image.addEventListener('change', update);
    video.addEventListener('input', update);

    update();
}

function createRemoveImageButton(image) {
    const button = document.createElement('button');
    button.type = 'button';
    button.className = 'btn btn-sm btn-outline-danger mt-2';
    button.textContent = 'Remove selected image';
    image.after(button);

    return button;
}

function lockImage(image, locked) {
    image.style.pointerEvents = locked ? 'none' : '';
    image.style.opacity = locked ? '0.5' : '';
    image.tabIndex = locked ? -1 : 0;
}

function lockVideo(video, locked) {
    video.readOnly = locked;
    video.style.opacity = locked ? '0.5' : '';
    video.placeholder = locked
        ? "This post can't have a video"
        : 'https://www.youtube.com/watch?v=...';
}