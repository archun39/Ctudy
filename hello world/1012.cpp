#include <vector>
#include <iostream>
#define endl '\n'
using namespace std;

int T;
int M = 50;
int N = 50;
int K = 2500;
int m,n,k;
vector<vector<int>> map;
vector<vector<bool>> isVisited;
int ans = 1;
int dx[4] = {-1,0,1,0};
int dy[4] = {0,1,0,-1};

void input(){
    cin >> m >> n >> k;
    int x,y;
    for(int i = 0; i < k; i++){
        cin >> x >> y;
        map[x][y] = 1;
    }
}

void reset(){
    map = vector<vector<int>>(M, vector<int>(N,0));
    isVisited = vector<vector<bool>>(M, vector<bool>(N,false));
    ans = 1;
}

void move(int x, int y){
    if(isVisited[x][y]) return;

    isVisited[x][y] = true;
    map[x][y] = ans;

    for(int i = 0; i < 4; i++){
        int nx = x + dx[i];
        int ny = y + dy[i];
        if(nx < 0 || nx >= m || ny < 0 || ny >= n) continue;
        if(!isVisited[nx][ny] && map[nx][ny] != 0){

            move(nx,ny);
        }
    }
}

void sol(){
    for(int i = 0; i < m; i++){
        for(int j = 0; j < n; j++){
            if(isVisited[i][j] || map[i][j] == 0) continue;
            move(i,j);
            ans++;
        }
    }
}

void print(){
    
    for(int j = 0; j < n; j++){
        for(int i = 0; i < m; i++){
            cout << map[i][j] << " ";
        }
        cout << endl;
    }
}

int main(){
    cin >> T;
    while (T--){
        
        reset();
        input();
        //print();
        sol();
        
        cout << ans-1 << endl;
        //print();
    }

    return 0;

}