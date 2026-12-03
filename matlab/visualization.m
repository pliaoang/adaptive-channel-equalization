function visualization(y_tr, y, MSE)
    % Visualization traing progress
    %
    % input:
    %   y - Equalized Signal
    %   d - Desired Signal
    %   MSE - Loss during training
    %
    % output:
    %   None

    % scatterplot(d');
    % title('Rx constellation before equalization');
    % axis([-3 3 -3 3]);
    scatterplot(y_tr);
    set(gca, 'Color', 'w'); % white axes background
    h = findobj(gca, 'Type', 'line');
    set(h, 'Color', 'b'); % blue markers
    set(gcf, 'Color', 'w'); % white figure background
    set(gca, 'XColor', 'k', 'YColor', 'k'); % black axis colors
    title('Training Mode y(n)');
    axis([-2 2 -2 2]);

    scatterplot(y);
    set(gca, 'Color', 'w'); % white axes background
    h = findobj(gca, 'Type', 'line');
    set(h, 'Color', 'b'); % blue markers
    set(gcf, 'Color', 'w'); % white figure background
    set(gca, 'XColor', 'k', 'YColor', 'k'); % black axis colors
    title('Decision Mode y(n)');
    axis([-2 2 -2 2]);
    
    % Plot MSE during training
    % figure
    % plot(MSE)
    % legend('MSE','Location','Best');
    % grid minor
    % xlabel('iterations');
    % ylabel('Mean squared error (dB)');
    % title('Loss');
end