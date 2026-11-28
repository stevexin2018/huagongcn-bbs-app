import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:huagongcn_bbs_app/api/api_service.dart';
import 'package:huagongcn_bbs_app/api/forum_site.dart';
import 'package:huagongcn_bbs_app/models/discussion.dart';
import 'package:huagongcn_bbs_app/providers/forum_provider.dart';
import 'package:huagongcn_bbs_app/providers/auth_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeApi extends ApiService {
  final offsets = <int>[];
  final responses = <Completer<List<Discussion>>>[];
  @override
  Future<List<Discussion>> getDiscussions({int offset=0,int limit=20,String? tagSlug}) {
    offsets.add(offset);
    final c=Completer<List<Discussion>>(); responses.add(c);return c.future;
  }
}
List<Discussion> rows(int from,int count)=>List.generate(count,(i)=>Discussion(id:'${from+i}',title:'topic'));

void main(){
  TestWidgetsFlutterBinding.ensureInitialized();
  test('second page appends and deduplicates; offset uses the received page size',() async {
    final api=FakeApi(),p=ForumProvider(apiService:api,initialize:false);
    final a=p.fetchDiscussions(refresh:true);api.responses.last.complete(rows(0,20));await a;
    final b=p.fetchDiscussions();await p.fetchDiscussions();expect(api.offsets,[0,20]);
    api.responses.last.complete(rows(19,20));await b;
    expect(p.discussions.length,39);final c=p.fetchDiscussions();expect(api.offsets.last,40);
    api.responses.last.complete(rows(40,2));await c;
    expect(p.hasMore,isFalse);await p.fetchDiscussions();expect(api.responses.length,3);
  });
  test('switching tag ignores stale response',() async {
    final a=FakeApi(),p=ForumProvider(apiService:a,initialize:false);
    final old=p.fetchDiscussions(refresh:true);p.selectTag('new');
    a.responses[1].complete(rows(60,1));await Future<void>.delayed(Duration.zero);
    a.responses[0].complete(rows(0,20));await old;expect(p.discussions.single.id,'60');
  });
  test('page failure keeps earlier results and retries same offset',() async {
    final a=FakeApi(),p=ForumProvider(apiService:a,initialize:false);
    final first=p.fetchDiscussions();a.responses.last.complete(rows(0,20));await first;
    final bad=p.fetchDiscussions();a.responses.last.completeError(StateError('offline'));await bad;
    expect(p.discussions.length,20);expect(p.errorMessage,isNotNull);
    final retry=p.retryOrLoadMore();a.responses.last.complete(rows(20,1));await retry;
    expect(a.offsets,[0,20,20]);expect(p.discussions.length,21);expect(p.errorMessage,isNull);
  });
  test('new origin never restores old credentials',() async {
    SharedPreferences.setMockInitialValues({'flarum_token':'test-only','flarum_user_id':'1'});
    final auth=AuthProvider();while(auth.isLoading){await Future<void>.delayed(Duration.zero);}
    expect(auth.isLoggedIn,isFalse);expect((await SharedPreferences.getInstance()).getString('flarum_token'),isNull);
    expect(Uri.parse(ApiService.baseUrl).host,ForumSite.host);expect(ForumSite.host,'bbs.huagongjxcn.com');
  });
}
