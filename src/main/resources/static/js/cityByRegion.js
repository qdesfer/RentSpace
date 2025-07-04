document.getElementById('regionSelect').addEventListener('change', function() {
    let regionId = this.value;
    let citySelect = document.getElementById('citySelect');

    citySelect.innerHTML = '<option value="">-- Виберіть місто --</option>'; // Очистити список міст
    citySelect.disabled = true; // Вимкнути селект, поки не завантажаться дані

    if (regionId) {
        fetch('/cities/' + regionId)
            .then(response => response.json())
            .then(data => {
                if (data.length > 0) {
                    data.forEach(city => {
                        let option = document.createElement('option');
                        option.value = city.id;
                        option.textContent = city.name;
                        citySelect.appendChild(option);
                    });
                    citySelect.disabled = false; // Увімкнути селект після завантаження даних
                } else {
                    citySelect.innerHTML = '<option value="">Немає міст у цьому регіоні</option>';
                }
            })
            .catch(error => console.error('Помилка:', error));
    }
});