console.log("worded");

const sideBarCloseBtn = document.querySelector(".nav-controller > div.close-btn");

sideBarCloseBtn.addEventListener("click", () => {
  console.log("d");
  const sideBar = document.querySelector("aside");
  sideBar.classList.toggle("collapse-side-bar");
});
