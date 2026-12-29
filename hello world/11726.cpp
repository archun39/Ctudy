#include <iostream>
#include <vector>
#include <cmath>
#define endl '\n'
using namespace std;

int n;
const int gar = 10007;
const int MAX = 1001;
int dp[MAX][MAX] = {0};

void input() {
    cin >> n;

}

int comb(int a, int b){
    if(b == 0){
        dp[a][b] = 1;
        return dp[a][b];
    }
    if(a == b){
        dp[a][b] = 1;
        return dp[a][b];
    }

    if(dp[a][b] != 0) return dp[a][b];
    dp[a][b] = (comb(a-1,b-1) + comb(a-1,b)) % gar;

    return dp[a][b];
}

int sol(int n){
    int ans = 0;
    for(int i = 0; i < n; i++){
        if(n - (i*2) >= 0) ans = (ans + comb(n-i, n-(i*2))) % gar;
        else return ans;
    }
    return ans;
}


int main() {

    input();
    cout << sol(n);

    return 0;
}