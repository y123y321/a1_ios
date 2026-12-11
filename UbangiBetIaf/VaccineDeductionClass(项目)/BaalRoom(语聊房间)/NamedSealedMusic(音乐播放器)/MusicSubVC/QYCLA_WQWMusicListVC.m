
#import "QYCLA_WQWMusicListVC.h"
#import "QYCLA_WQWMusicListCell.h"
#import "UIScrollView+EmptyDataSet.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_VoiceRoomMusicTool.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_DownloadTool.h"
#import "QYCLA_YCMenuView.h"

@interface QYCLA_WQWMusicListVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,MusicCellDelegate>


@property(nonatomic, weak) UITableView *qyParm_musicTable;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property(nonatomic, assign) NSInteger selectIndex;

@end

@implementation QYCLA_WQWMusicListVC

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
    [table whc_AutoSize:0 top:0 right:0 bottom:0];
    
    self.qyParm_musicTable = table;
    
    
    
    [self.qyParm_playBtn addTarget:self action:@selector(sweet_playMusic:) forControlEvents:UIControlEventTouchUpInside];
    [self qyFunc_getData];
    [self qyFunc_setData];
    [self addRouter];

    
    MJWeakSelf
    table.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [weakSelf qyFunc_getData];
    }];;
    
    [self getMyListData];
}

- (void)addRouter {
    MJWeakSelf
    [QYCLA_MGJRouter registerURLPattern:kHMD("local_sever_delete/:music_path") toHandler:^(NSDictionary *routerParameters) {

        NSString *path = routerParameters[kHMD("music_path")];

        [weakSelf deleteMusic:path];
    }];
    [QYCLA_MGJRouter registerURLPattern:kHMD("local_sever_add") toHandler:^(NSDictionary *routerParameters) {

        [weakSelf qyFunc_getData];
    }];

}


- (void)qyFunc_didFinishPlaying {
}

- (void)stopMusic {
    MJWeakSelf
    dispatch_async(dispatch_get_main_queue(), ^{
        weakSelf.qyParm_playBtn.selected = false;
    });
    [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
}

- (void)getMyListData {
    NSDictionary *parm = @{@"page":@(1),kHMD("pagesize"):@(9999)};

    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_roomGetUserMusicListWithParameters:parm qySucHandler:^(id  _Nonnull responseObject) {
        
        
        NSArray *ar1 = [NSArray yy_modelArrayWithClass:[QYCLA_ServerMusicModel class] json:[responseObject[@"list"] yy_modelToJSONString]];

        
        NSMutableArray *ar1r = [NSMutableArray array];
        
        for (QYCLA_ServerMusicModel *model in ar1) {
            BOOL isAdd = true;
            for (QYCLA_AddMusicModel *model2 in weakSelf.dataSourceArray) {
                if (!model2.isUpload) {
                    if ([model2.music_source_id isEqualToString:model.music_source_id]) {
                        isAdd = false;
                        break;
                    }
                }
            }
            if (isAdd) {
                QYCLA_AddMusicModel *model3 = [QYCLA_AddMusicModel yy_modelWithJSON:[model yy_modelToJSONString]];
                model3.musicName = model.music_source_title;
                [ar1r insertObject:model3 atIndex:0];
            }
        }
        if (ar1r.count > 0) {
            [weakSelf.dataSourceArray insertObjects:ar1r atIndex:0];
            [QYCLA_UserDefaults qyFunc_storeMusicList:weakSelf.dataSourceArray];
            [weakSelf reloadSelectIndex];
            [weakSelf.qyParm_musicTable reloadData];
        }
    } tableView:self.qyParm_musicTable];
}

- (void)qyFunc_getData {
    [self.dataSourceArray removeAllObjects];
    NSArray *array = [QYCLA_UserDefaults qyFunc_getMusicList];
    [self.dataSourceArray addObjectsFromArray:array];
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.qyParm_musicTable reloadData];
    });
    [self reloadSelectIndex];
    
    [self.qyParm_musicTable.mj_header endRefreshing];
}

- (void)reloadSelectIndex {
    __block NSInteger playIndex = -1;
    QYCLA_MyMusicModel *model = [QYCLA_UserDefaults qyFunc_getMusicModel];
    [self.dataSourceArray enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        QYCLA_AddMusicModel*model2 = (QYCLA_AddMusicModel *)obj;
        if ([model.currentMusicPath isEqualToString:model2.musicPath]) {
            if (model.status == YZEMyMusicPlaying || model.status == YZEMyMusicPause) {
                playIndex = idx;
                *stop = true;
            }
        }
    }];
    if (playIndex == self.selectIndex) {
        return;
    }
    self.selectIndex = playIndex;
}


- (void)playIndex:(NSInteger)index {
    if (self.selectIndex == index) {
        [self sweet_playMusic:self.qyParm_playBtn];
        return;
    }
    QYCLA_AddMusicModel *model2 = [self.dataSourceArray ls_objectAtIndex:index];
    if (!model2.musicPath.isNotBlank) {
        [Toast showTipsViewWithString:@"歌曲暂未下载"];
        return;
    }
    [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_playMusicWithIndex:index];
    [self qyFunc_setData];
    self.selectIndex = index;
    [self.qyParm_musicTable reloadData];
}
- (void)qyFunc_setData {
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    self.qyParm_playBtn.selected = musicModel.status ==YZEMyMusicPlaying;
}



- (void)qyFunc_playUp {
    NSInteger playIndex = self.selectIndex -1;
    if (playIndex<0) {
        [Toast showTipsViewWithString:@"没有上一首啦"];
        return;
    }
    [self playIndex:playIndex];
}
- (void)qyFunc_playDown {
    
 
    if (self.dataSourceArray.count == 0) {
        [Toast showTipsViewWithString:@"没有下一首啦"];
        return;
    }
    MJWeakSelf
    dispatch_async(dispatch_get_main_queue(), ^{
        weakSelf.qyParm_playBtn.selected = true;
    });
    [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_nextMusic];
    [self reloadSelectIndex];
    [self.qyParm_musicTable reloadData];
}

- (void)sweet_playMusic:(UIButton *)btn {
    
    if (self.dataSourceArray.count == 0){
        [Toast showTipsViewWithString:@"去下载其他的音乐哦"];
        return;
    }
    btn.selected = !btn.selected;
    if (btn.selected) {
        if (self.selectIndex == -1) {
            [self playIndex:0];
        }else{
            [self qyFunc_muteLoacal:false];
        }
    }else{
        [self qyFunc_muteLoacal:true];
    }
}

- (void)qyFunc_muteLoacal:(BOOL)mute {
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    if (mute == YES) {
        [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer pause];
        musicModel.status = YZEMyMusicPause;
    } else {
        [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer resume];
         musicModel.status = YZEMyMusicPlaying;
    }
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    [self.qyParm_musicTable reloadData];
}


- (void)deleteMusic:(NSString *)path {
    __block NSInteger index = -1;
    [self.dataSourceArray enumerateObjectsUsingBlock:^(QYCLA_AddMusicModel *  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if ([obj.musicPath isEqualToString:path]) {
            index = idx;
            *stop = true;
        }
    }];
    [self deleteMusicByIndex:index];
}

- (void)deleteMusicByIndex:(NSInteger)index {
    QYCLA_AddMusicModel *model = self.dataSourceArray[index];
    if (self.selectIndex == index) {
        [self stopMusic];
    }
    if (model.musicPath.isNotBlank) {
        NSString *uploadDirPath = [NSString qyFunc_getUploadMusicDocumentPath];
        NSString *filePath = [uploadDirPath stringByAppendingPathComponent:model.musicPath];
        [QYCLA_CZHFileTool qyFunc_deleteFileWithPath:filePath];
    }
    if (index >= 0) {
        [self.dataSourceArray removeObject:model];
        [self reloadSelectIndex];
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.qyParm_musicTable reloadData];
        });
        [QYCLA_UserDefaults qyFunc_storeMusicList:self.dataSourceArray];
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


    QYCLA_MyMusicModel *model = [QYCLA_UserDefaults qyFunc_getMusicModel];
    QYCLA_AddMusicModel *model2 = self.dataSourceArray[indexPath.row];
    [cell qyFunc_setMyModelData:model2];
    
    cell.qyParm_playView.hidden = true;
    if ([model.currentMusicPath isEqualToString:model2.musicPath]) {
        if (model.status == YZEMyMusicPlaying||model.status == YZEMyMusicPause) {
            cell.qyParm_playView.hidden = false;
        }
    }
    return cell;
}

- (void)qyFunc_musicClickLeft:(NSInteger)index{
    QYCLA_AddMusicModel *model2 = self.dataSourceArray[index];
    model2.inDownload = true;
    [self.qyParm_musicTable reloadRow:index inSection:0 withRowAnimation:(UITableViewRowAnimationNone)];
    
    NSFileManager *manager = [NSFileManager defaultManager];
    NSString *uploadDirPath = [NSString qyFunc_getUploadMusicDocumentPath];
    
    NSString *dicePath = [uploadDirPath substringWithRange:NSMakeRange(0, uploadDirPath.length-1)];
    if (![manager fileExistsAtPath:dicePath]) {
        [manager createDirectoryAtPath:dicePath withIntermediateDirectories:YES attributes:nil error:nil];
    }

    NSString *fileName = [NSString stringWithFormat:@"%@.%@",model2.musicName,[model2.music_source_url pathExtension]];
    NSString *fileBDPath = [uploadDirPath stringByAppendingPathComponent:fileName];
    if ([manager fileExistsAtPath:fileBDPath]) {
        model2.musicPath = fileName;
        [QYCLA_UserDefaults qyFunc_storeMusicList:self.dataSourceArray];
        [self.qyParm_musicTable reloadRow:index inSection:0 withRowAnimation:(UITableViewRowAnimationNone)];
    }else{
        MJWeakSelf
        [QYCLA_DownloadTool qyFunc_downloadWithDownloadString:model2.music_source_url downloadPath:fileBDPath compleHandler:^(NSURLResponse *response, NSURL *filePath, NSError *error) {
            if (error == nil) {
//                NSString *field = [filePath.absoluteString stringByReplacingOccurrencesOfString:@"file://" withString:@""];

                
                NSArray *array = [QYCLA_UserDefaults qyFunc_getMusicList];
                QYCLA_AddMusicModel *model23232 = array[index];
                model23232.musicPath = fileName;
                [QYCLA_UserDefaults qyFunc_storeMusicList:array];

                model2.musicPath = fileName;
                model2.inDownload = false;
                [weakSelf.qyParm_musicTable reloadRow:index inSection:0 withRowAnimation:(UITableViewRowAnimationNone)];
            }else{
                [Toast showTipsViewWithString:@"下载失败"];
                model2.inDownload = false;
                [weakSelf.qyParm_musicTable reloadRow:index inSection:0 withRowAnimation:(UITableViewRowAnimationNone)];

            }
        }];
    }
}

- (void)qyFunc_musicClickRight:(NSInteger)index{

    QYCLA_WQWMusicListCell *cell = [self.qyParm_musicTable cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    
    MJWeakSelf;
    YCMenuAction *action1 = [YCMenuAction actionWithTitle:@"删除歌曲" image:nil handler:^(YCMenuAction *action) {
        [weakSelf mendDelete:index];
    }];
    
    NSMutableArray *arr1 = [NSMutableArray array];
    [arr1 addObject:action1];
    
    QYCLA_AddMusicModel *model2 = self.dataSourceArray[index];

    if (!model2.isUpload) {
        YCMenuAction *action2 = [YCMenuAction actionWithTitle:@"举报歌曲" image:nil handler:^(YCMenuAction *action) {
            [QYCLA_YZEGlobalTool qyFunc_showTextTitle:@"举报歌曲" content:@"举报理由" rightRititle:@"提交" rightAction:^(NSString * _Nonnull str) {
                [QYCLA_CommonRequestManager qyFunc_roomReportMusicWithParameters:@{kHMD("music_source_id"):model2.music_source_id,@"desc":str} qySucHandler:^(id  _Nonnull responseObject) {

                }];
            }];
        }];
        [arr1 addObject:action2];
    }
    
    CGFloat width = kScaleWidth(80);
    QYCLA_YCMenuView *qyParm_menuView = [QYCLA_YCMenuView menuWithActions:arr1 width:width relyonView:cell.qyParm_musicReportButton];
    qyParm_menuView.needBackView = true;
    qyParm_menuView.qyParm_menuColor = [UIColor whiteColor];
    qyParm_menuView.separatorColor = [UIColor whiteColor];
    qyParm_menuView.qyParm_menuCellHeight = kScaleWidth(36);
    qyParm_menuView.qyParm_textFont = kGlobelRegularFont(14);
    qyParm_menuView.textColor = kTitleColor222;
    [qyParm_menuView show];

}

- (void)mendDelete:(NSInteger)index {
    QYCLA_AddMusicModel *model2 = self.dataSourceArray[index];
    if (model2.isUpload) {
        [self deleteMusicByIndex:index];
        return;
    }
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_roomAddDelMusicWithParameters:@{kHMD("music_source_id"):model2.music_source_id,kHMD("operate"):kHMD("del")} qySucHandler:^(id  _Nonnull responseObject) {

        [weakSelf deleteMusicByIndex:index];
    }];

}



- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [self playIndex:indexPath.row];
}



- (NSMutableArray *)dataSourceArray {

    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"列表空空如也，去添加音乐吧～";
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

- (void)dealloc{
    kLog(@"音乐销毁1");
}

@end
