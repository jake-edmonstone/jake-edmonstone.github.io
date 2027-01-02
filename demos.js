const motion = matchMedia("(prefers-reduced-motion: reduce)");
const videos = document.querySelectorAll("video");
const observer = new IntersectionObserver(entries => {
  for (const entry of entries) {
    const video = entry.target;
    if (!entry.isIntersecting || video.hidden) {
      video.pause();
      continue;
    }
    if (!video.src) video.src = video.dataset.src;
    video.play().catch(error => {
      if (error.name !== "AbortError") video.nextElementSibling.hidden = false;
    });
  }
});

function updateDemos() {
  observer.disconnect();
  for (const video of videos) {
    video.hidden = motion.matches;
    video.nextElementSibling.hidden = !motion.matches;
    if (motion.matches) video.pause();
    else observer.observe(video);
  }
}

motion.addEventListener("change", updateDemos);
updateDemos();
