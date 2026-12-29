#include <iostream>
#define endl '\n'
using namespace std;

const int MAX = 9;
int n, m;
int arr[MAX];        // 지금까지 고른 수열
bool used[MAX];      // 숫자 i를 이미 골랐는지

void input() {
    cin >> n >> m;
}

// depth: 지금까지 고른 개수
void dfs(int depth) {
    // 1. 종료 조건: M개를 다 골랐으면 출력
    if (depth == m) {
        for (int i = 0; i < m; i++) cout << arr[i] << ' ';
        cout << endl;
        return;
    }

    // 2. 1부터 N까지 안 쓴 숫자를 하나씩 골라보기
    for (int i = 1; i <= n; i++) {
        if (used[i]) continue;

        used[i] = true;      // 고르고
        arr[depth] = i;
        dfs(depth + 1);      // 다음 자리로
        used[i] = false;     // 되돌리기
    }
}

int main() {
    ios::sync_with_stdio(false);
    cin.tie(0);

    input();
    dfs(0);

    return 0;
}
