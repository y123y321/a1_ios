
#import "QYCLA_WQWMusicAllListVC.h"
#import "QYCLA_WQWMusicListCell.h"
#import "UIScrollView+EmptyDataSet.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_VoiceRoomMusicTool.h"
#import "QYCLA_WQWMusicSearchView.h"

@interface QYCLA_WQWMusicAllListVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,YZESearchNavigationBarDelegate,MusicCellDelegate>
@property(nonatomic, assign) NSInteger page;

@property(nonatomic, weak) UITableView *qyParm_musicTable;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property (nonatomic, copy) NSString *qyParm_searchString;

@end

@implementation QYCLA_WQWMusicAllListVC



- (void)viewDidLoad {
    [super viewDidLoad];

    UITableView *table = [UITableView new];
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.showsVerticalScrollIndicator = false;
    table.dataSource = self;
    table.delegate = self;
    table.emptyDataSetSource = self;
    [table registerClass:[QYCLA_WQWMusicListCell class] forCellReuseIdentifier:kHMD("QYCLA_WQWMusicListCell")];


    [self.view addSubview:table];
    [table whc_AutoSize:0 top:kScaleWidth(32)+5 right:0 bottom:0];
    
    self.qyParm_musicTable = table;
    

    MJWeakSelf
    table.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf getListData];
    }];;

    table.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf getListData];
    }];
    
    self.page = 1;
    self.qyParm_searchString = @"";

    [self getListData];

    
    if (!self.isSearch) {
        [self.view addSubview:self.qyParm_search];
        self.qyParm_search.whc_Height(kScaleWidth(32)).whc_TopSpace(5).whc_LeftSpace(kScaleWidth(36)).whc_RightSpace(0);
        self.qyParm_search.qyParm_searchButton.hidden = true;

        UIButton *but = [UIButton new];
        [self.view addSubview:but];
        but.whc_SizeEqualView(self.qyParm_search).whc_CenterToView(CGPointZero, self.qyParm_search);
        [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            QYCLA_WQWMusicSearchView *settingView = [[QYCLA_WQWMusicSearchView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
            [QYCLA_YZEGlobalTool showCustomView:settingView];
        }];
    }else{
        [self.qyParm_search.qyParm_searchButton removeAllTargets];
        [self.qyParm_search.qyParm_searchButton addTarget:self action:@selector(touchSearch) forControlEvents:UIControlEventTouchUpInside];
        [self.qyParm_search.qyParm_searchButton setTitle:@"搜索" forState:UIControlStateNormal];
        [self.qyParm_search.qyParm_searchButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    }

    

}

- (void)getListData {
    NSDictionary *parm = @{@"page":@(self.page),kHMD("pagesize"):@(qyParm_MCOListMaxcount),kHMD("keyword"):self.qyParm_searchString};

    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_roomGetMusicListWithParameters:parm qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *ar1 = [NSArray yy_modelArrayWithClass:[QYCLA_ServerMusicModel class] json:[responseObject[@"list"] yy_modelToJSONString]];

        if (weakSelf.page == 1) {
            [weakSelf.dataSourceArray removeAllObjects];
            weakSelf.qyParm_musicTable.mj_footer.hidden = false;
        }
        if (ar1.count < qyParm_MCOListMaxcount) {
            weakSelf.qyParm_musicTable.mj_footer.hidden = true;
        }
        [weakSelf.dataSourceArray addObjectsFromArray:ar1];
        [weakSelf.qyParm_musicTable reloadData];
    } tableView:self.qyParm_musicTable];
}

- (void)touchSearch {
    [self getListData];
    [self.qyParm_search.qyParm_searchTF resignFirstResponder];
}

- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar didClickToSearch:(NSString *)qyParm_searchString {
    
    if (!qyParm_searchString.isNotBlank) {
        return;
    }
    self.qyParm_searchString = qyParm_searchString;
    [self getListData];
}

- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar textDidChanged:(NSString *)qyParm_searchString {
    self.qyParm_searchString = qyParm_searchString;
    if (!qyParm_searchString.isNotBlank) {
        [self getListData];
    }
}






- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(60);
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_WQWMusicListCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("QYCLA_WQWMusicListCell")];

    cell.index = indexPath.row;
    cell.delegate = self;
    cell.qyParm_playView.hidden = true;

    QYCLA_ServerMusicModel *model2 = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setModelData:model2];
    
    return cell;
}

- (void)qyFunc_musicClickLeft:(NSInteger)index{
    QYCLA_ServerMusicModel *model2 = self.dataSourceArray[index];

    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_roomAddDelMusicWithParameters:@{kHMD("music_source_id"):model2.music_source_id,kHMD("operate"):kHMD("add")} qySucHandler:^(id  _Nonnull responseObject) {

        
        QYCLA_AddMusicModel *model = [QYCLA_AddMusicModel yy_modelWithJSON:[model2 yy_modelToJSONString]];
        model.musicName = model2.music_source_title;
        
        model2.added = @"Y";

        NSMutableArray <QYCLA_AddMusicModel *>*totalListArray = [NSMutableArray arrayWithArray:[QYCLA_UserDefaults qyFunc_getMusicList]];
        [totalListArray insertObject:model atIndex:0];
        [QYCLA_UserDefaults qyFunc_storeMusicList:totalListArray];
        [QYCLA_MGJRouter openURL:kHMD("local_sever_add")];
        [weakSelf.qyParm_musicTable reloadRow:index inSection:0 withRowAnimation:(UITableViewRowAnimationNone)];
        [Toast showTipsViewWithString:@"添加成功"];
    }];
}


- (void)qyFunc_musicClickRight:(NSInteger)index{
    QYCLA_ServerMusicModel *model2 = self.dataSourceArray[index];
    [QYCLA_YZEGlobalTool qyFunc_showTextTitle:@"举报歌曲" content:@"举报理由" rightRititle:@"提交" rightAction:^(NSString * _Nonnull str) {
        [QYCLA_CommonRequestManager qyFunc_roomReportMusicWithParameters:@{kHMD("music_source_id"):model2.music_source_id,@"desc":str} qySucHandler:^(id  _Nonnull responseObject) {

            [Toast showTipsViewWithString:@"已提交举报"];
        }];
    }];
}


- (NSMutableArray *)dataSourceArray {

    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"没有音乐哦～";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;
}


- (UIView *)listView{
    return self.view;
}
- (QYCLA_SearchNavigationBar *)qyParm_search{
    if (!_qyParm_search) {
        QYCLA_SearchNavigationBar *search = [QYCLA_SearchNavigationBar new];
        [search qyFunc_updatePlaceHolder:@"输入歌名、歌手名进行搜索"];
        search.delegate = self;
        _qyParm_search = search;
    }
    return _qyParm_search;
}

- (void)dealloc{
    kLog(@"音乐销毁2");
}


@end
