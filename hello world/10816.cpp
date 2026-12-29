#include <iostream>
#include <unordered_map>
using namespace std;

const int MAX = 500001;
int n,m;

void sol(){
    cin >> n;
    unordered_map<int,int> card;
    for(int i = 0; i < n; i++){
        int num;
        cin >> num;
        card[num] += 1;
    }
    cin >> m;
    for(int i = 0; i < m; i++){
        int num;
        cin >> num;
        cout << card[num] << " ";
    }    
}

int main(){
    ios::sync_with_stdio(false);   // C 입출력과의 동기화 끄기 → cin/cout 자체가 빨라짐
    cin.tie(nullptr); 
    sol();
    return 0;
}