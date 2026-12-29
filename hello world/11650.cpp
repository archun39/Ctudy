#include <iostream>
#include <vector>
#include <algorithm>
#define endl '\n'
using namespace std;

int N;
vector<pair<int,int>> pos;

void input(){
    cin >> N;
    pos = vector<pair<int,int>> (N);

    for(int i = 0; i < N; i++){
        cin >> pos[i].first >> pos[i].second;
    }
}

bool cmp(pair<int,int> A, pair<int,int> B) {
    if(A.first == B.first) return A.second < B.second;
    return A.first < B.first;
}

void print(){
    for(int i = 0; i < N; i++){
        cout << pos[i].first << " " << pos[i].second << endl;
    }
}

int main(){
    input();
    sort(pos.begin(), pos.end(), cmp);
    print();
    return 0;
}
