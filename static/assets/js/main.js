// Start each skill bar empty, then grow it to its level once the page has loaded
var bars = document.querySelectorAll('.level-bar-inner');

bars.forEach(function (bar) {
    bar.style.width = '0';
});

window.addEventListener('load', function () {
    bars.forEach(function (bar) {
        bar.style.width = bar.dataset.level;
        bar.animate([{ width: '0' }, { width: bar.dataset.level }], {
            duration: 800,
            easing: 'ease-in-out',
        });
    });
});
