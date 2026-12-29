//미로 탐색
#include <iostream>
#include <vector>
#include <queue>
#define endl '\n'
using namespace std;

const int N = 101;
const int M = 101;

vector<vector<char>> board = vector<vector<char>>(N, vector<char>(M, '0'));
vector<vector<bool>> isVisited = vector<vector<bool>>(N, vector<bool>(M, false));
vector<vector<int>> score = vector<vector<int>>(N, vector<int>(M,1));

int dx[4] = {0,-1,0,1};
int dy[4] = {1,0,-1,0};

int n,m;

void input(){
    cin >> n >> m;
    for(int i = 1; i <= n; i++){
        for(int j = 1; j <= m; j++){
            char c;
            cin >> c;
            board[i][j] = c;
        }
    }
}

void print(){
    for(int i = 1; i <= n; i++){
        for(int j = 1; j <= m; j++){
            cout << board[i][j];
        }
        cout << endl;
    }
}

bool isOut(int x, int y){
    if(x < 1 || y < 1 || x > n || y > m) return true;
    return false;
}

void sol(){
    queue<pair<int,int>> q;
    q.push(make_pair(1,1));
    isVisited[1][1] = true;

    while(!q.empty()){
        int x = q.front().first;
        int y = q.front().second;
        q.pop();


        for(int i = 0; i < 4; i++){
            int nx = x + dx[i];
            int ny = y + dy[i];
            if(isOut(nx,ny)) continue;
            if(board[nx][ny] != '0' && !isVisited[nx][ny]){
                score[nx][ny] = score[x][y] + 1;
                isVisited[nx][ny] = true;
                q.push(make_pair(nx,ny));
            } 
        }
    }

}

int main(){

    input();
    sol();

    cout << score[n][m];

    return 0;
}