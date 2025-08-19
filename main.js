$(document).ready(function () {

    // Выбор темы из списка
    $('.themes').click(function() {
        $('.themes').removeClass('selected_position');
        $(this).addClass('selected_position');

        var theme_id = $(this).attr('id').replace('theme_', '');

        $.ajax({
            type: "POST",
            url: "./posts.php",
            data: {subtheme: true, theme_id: theme_id},
            success: function (response) {
                response = JSON.parse(response);
                $('.subtheme-group').empty();
                for (var i = 0; i < response.length; i++) {
                    $('.subtheme-group').append('<li class="list-group-item subthemes" id="subtheme_' + response[i].id + '">' + response[i].title + '</li>');
                }  
            }
        });
    });

    // выбор подтемы из списка
    $(document).on("click", ".subthemes", function() {
        $('.subthemes').removeClass('selected_position');
        $(this).addClass('selected_position');

        var subtheme_id = $(this).attr('id').replace('subtheme_', '');

        $.ajax({
            type: "POST",
            url: "./posts.php",
            data: {content: true, subtheme_id: subtheme_id},
            success: function (response) {
                response = JSON.parse(response);
                $('#contents').empty();
                $('#contents').append(response[0].content);
            }
        });
    });


    // Выбор первой темы и первой подтемы по умолчанию
    $('#theme_1').click();
    // задержка в 500 мс
    setTimeout(function() {
        $("#subtheme_1").click();
    }, 500);

});