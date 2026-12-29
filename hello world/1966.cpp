#include <iostream>
#include <queue>
using namespace std;

int T;
int n,m;
const int MAX = 101;
priority_queue<int> pq;
queue<pair<int,int>> q;
queue<int> answer;
void reset() { 
    q = queue<pair<int,int>>();
    pq = priority_queue<int>();
    answer = queue<int>();
}

void input() {
    cin >> n >> m;
    for(int i = 0; i < n; i++){
        int tmp;
        cin >> tmp;
        q.push(make_pair(i,tmp));
        pq.push(tmp);
    }
}

int sol() {
    while(!q.empty()){
        int cur = pq.top();
        auto [idx, priority] = q.front();
        if(cur == priority){
            answer.push(idx);
            pq.pop();
            q.pop();
        }
        else{
            q.push(make_pair(idx, priority));
            q.pop();
        }
    }
    int ans = 0;
    while(!answer.empty()){
        ans++;
        if(answer.front() == m) return ans;
        answer.pop();
    }
    return ans;
}


int main() {

    cin >> T;

    while(T--){
        reset();
        input();
        cout << sol() << '\n';
    }
    return 0;
}