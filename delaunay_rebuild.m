function delaunay_rebuild()
  clf; close all; clc;

  % -------------------- генеруємо неопуклу область --------------------
  N = 14;
  P = rand(N,2)*10;
  P(end+1,:) = [5 2.0];
  P(end+1,:) = [4.7 3.3];

  % -------------------- початкова триангуляція ------------------------
  T = initial_triangulation(P);

  % -------------------- перебудова до Делоне --------------------------
  T2 = make_delaunay(T, P);

  % -------------------- малюємо дві сітки -----------------------------
  figure(1); draw_mesh(P,T , 'Початкова триангуляція');
  figure(2); draw_mesh(P,T2, 'Після фліпу  →  Делоне');
end


% ======================================================================
%            1) Початкова триангуляція (без перетинів)
% ======================================================================
function T = initial_triangulation(P)
  n = rows(P);  T = [];
  for i=1:n-2
    for j=i+1:n-1
      for k=j+1:n
        if area(P(i,:),P(j,:),P(k,:)) > 1e-3
          if ~edges_intersect(P,[i j k])
            T(end+1,:) = [i j k];
          end
        end
      end
    end
  end
end


function ok = edges_intersect(P, tri)
  e = [tri([1 2]); tri([2 3]); tri([3 1])];
  ok = false;
  for i = 1:size(e,1)
    for j = i+1:size(e,1)
      if segments_intersect(P(e(i,1),:),P(e(i,2),:),P(e(j,1),:),P(e(j,2),:))
        ok = true; return;
      end
    end
  end
end


% ======================================================================
%            2) Делоне – фліп ребер
% ======================================================================
function T = make_delaunay(T,P)
  changed = true;
  while changed
    changed = false;
    for a = 1:rows(T)-1
      for b = a+1:rows(T)
        t1 = T(a,:);  t2 = T(b,:);
        common = intersect(t1,t2);

        if length(common)==2 % спільне ребро → можемо фліпати
          c = setdiff(t1,common);
          d = setdiff(t2,common);

          % 🔥 ВИПРАВЛЕНО – передаємо координати (P(d,:) замість P(d))
          if inCircle(P(d,:),P(common(1),:),P(common(2),:),P(c,:))

            T([a b],:) = [];               % видаляємо старі
            T(end+1,:) = [c common(1) d];  % додаємо нові
            T(end+1,:) = [c d common(2)];
            changed = true;
            break;
          end
        end
      end
      if changed, break; end
    end
  end
end


% ======================================================================
%                            МАТЕМАТИКА
% ======================================================================
function inside = inCircle(D,A,B,C)
  M = [A(1)-D(1), A(2)-D(2), (A(1)-D(1))^2+(A(2)-D(2))^2;
       B(1)-D(1), B(2)-D(2), (B(1)-D(1))^2+(B(2)-D(2))^2;
       C(1)-D(1), C(2)-D(2), (C(1)-D(1))^2+(C(2)-D(2))^2];
  inside = det(M) > 0;
end

function A = area(a,b,c)
  A = abs(det([b-a; c-a]))/2;
end

function s = segments_intersect(A,B,C,D)
  s = ccw(A,C,D) ~= ccw(B,C,D) && ccw(A,B,C) ~= ccw(A,B,D);
end

function r = ccw(a,b,c)
  r = (c(2)-a(2))*(b(1)-a(1)) > (b(2)-a(2))*(c(1)-a(1));
end


% ======================================================================
%                            ВІЗУАЛ
% ======================================================================
function draw_mesh(P,T,title_text)
  hold on; grid on;
  for i=1:rows(T)
    tri=T(i,:);
    x=P(tri,1); y=P(tri,2);
    patch(x,y,'white','EdgeColor','k','LineWidth',1.5);
  end
  plot(P(:,1),P(:,2),'or','MarkerFaceColor','r','MarkerSize',6)
  axis equal tight;
  title(title_text,'FontSize',14);
end


