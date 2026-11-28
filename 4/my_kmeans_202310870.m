function [Final_label, my_CP] = my_kmeans_202310870(setdata, grp, class)

    my_CP = setdata(1:grp, :);

    % [1단계: 초기 객체 군집 배정]
    my_label = zeros(length(setdata), 1);
    for kk = 1:length(setdata)
        tmp_set = setdata(kk, :);
        udist = zeros(grp, 1);
        for jj = 1:grp
            udist(jj, 1) = norm(tmp_set - my_CP(jj, :));
        end
        [~, si] = sort(udist, 'ascend');
        my_label(kk, 1) = class(si(1));
    end

    chk = 1;
    Final_label = zeros(length(setdata), 1);

    % [2, 3단계 & 1단계 반복: 수렴할 때까지 중심 좌표 재계산 및 데이터 재할당]
    while(chk)
        % 중심 좌표 계산
        for kk = 1:grp
            idx = find(my_label == class(kk));
            tmp_data = setdata(idx, :);
            if ~isempty(tmp_data)
                my_CP(kk, :) = mean(tmp_data);
            end
        end

        % 새로운 중심 좌표로 데이터 재할당
        my_label_new = zeros(length(setdata), 1);
        for kk = 1:length(setdata)
            tmp_set = setdata(kk, :);
            udist = zeros(grp, 1);
            for jj = 1:grp
                udist(jj, 1) = norm(tmp_set - my_CP(jj, :));
            end
            [~, si] = sort(udist, 'ascend');
            my_label_new(kk, 1) = class(si(1));
        end

        % 수렴 조건 점검 (이전 할당 결과와 동일한지 확인)
        idx_diff = find(my_label_new ~= my_label);
        if isempty(idx_diff)
            Final_label = my_label_new;
            break;
        else
            my_label = my_label_new;
        end
    end
end