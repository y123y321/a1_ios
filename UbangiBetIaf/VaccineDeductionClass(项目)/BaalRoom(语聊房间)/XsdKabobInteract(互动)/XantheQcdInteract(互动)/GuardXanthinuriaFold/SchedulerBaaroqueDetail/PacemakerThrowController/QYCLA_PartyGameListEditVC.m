
#import "QYCLA_PartyGameListEditVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_PartyGameListEditCell.h"
#import "QYCLA_PartyGameModel.h"
#import "QYCLA_PartyGameEditVC.h"



@interface QYCLA_PartyGameListEditVC ()< UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, weak) UITableView *tableView;

@property (nonatomic, strong) NSArray *qyParm_gameArrays;
@property (nonatomic, weak) UIButton *qyParm_addBtn;

@property(nonatomic, assign) BOOL isEdit;
@property(nonatomic, assign) BOOL needChange;
@end

@implementation QYCLA_PartyGameListEditVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"房间游戏";

    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(edit) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"管理"];
    self.view.backgroundColor = [UIColor whiteColor];

    UITableView *table = [UITableView new];
    table.showsVerticalScrollIndicator = false;
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.backgroundColor = [UIColor clearColor];
    self.tableView = table;
    table.delegate = self;
    table.dataSource = self;
    [self.view addSubview:table];
    table.whc_BottomSpace(50).whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0);
    
    UIButton *but = [UIButton new];
    self.qyParm_addBtn = but;
    [but.titleLabel setFont:kGlobelRegularFont(16)];
    [but setTitleColor:[UIColor whiteColor] forState:UIControlStateHighlighted];
    [but setBackgroundColor:kThemeColor];
    [but setTitle:@"添加自定义" forState:UIControlStateNormal];
    [self.view addSubview:but];
    but.whc_BottomSpace(5).whc_CenterX(0).whc_Size(kScaleWidth(280), 45);
    but.layer.cornerRadius = 22.5;
    but.layer.masksToBounds = true;
    [but addTarget:self action:@selector(touchDelete:) forControlEvents:UIControlEventTouchUpInside];
    [self getData];
}
- (void)edit {
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(cancelClick) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"取消"];
    self.isEdit = true;
    [self.qyParm_addBtn setTitle:@"删除" forState:UIControlStateNormal];
    [self.tableView reloadData];
}
- (void)cancelClick {
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(edit) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"管理"];
    self.isEdit = false;
    [self.tableView reloadData];
    [self.qyParm_addBtn setTitle:@"添加自定义" forState:UIControlStateNormal];
}

- (void)touchDelete:(UIButton *)sender {
    if ([sender.titleLabel.text isEqualToString:@"删除"]) {
        NSMutableArray *arr = @[].mutableCopy;
        for (QYCLA_PartyGameModel *model in self.qyParm_gameArrays) {
            if (model.deleteSelect) {
                [arr addObject:model.room_game_id];
            }
        }
        if (arr.count > 0) {
            MJWeakSelf
            [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/deleteRoomGame") pamameters:@{@"room_id":self.roomId,kHMD("game_id"):[arr componentsJoinedByString:@","]} qySucHandler:^(id  _Nonnull responseObject) {
                
                [Toast showTipsViewWithString:@"删除成功"];
                [weakSelf getData];
            } qyFiaHandler:^(NSError * _Nonnull error) {
            } showLoading:true];
        }else{
            [Toast showTipsViewWithString:@"未选中玩法"];
        }
    }else{
        QYCLA_PartyGameEditVC *vc = [QYCLA_PartyGameEditVC new];
        vc.roomId = self.roomId;
        vc.qyParm_requestKey = kHMD("add");

        MJWeakSelf
        vc.reloadData = ^{
            [weakSelf getData];
        };
        [self.navigationController pushViewController:vc animated:true];
    }
}

- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/getRoomGame") pamameters:@{@"room_id":self.roomId} qySucHandler:^(id  _Nonnull responseObject) {


        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_PartyGameModel class] json:[[[responseObject objectForKey:@"d"] objectForKey:@"list"] yy_modelToJSONString]];



        weakSelf.qyParm_gameArrays = arr;
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.qyParm_gameArrays.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return [QYCLA_PartyGameListEditCell whc_CellHeightForIndexPath:indexPath tableView:tableView];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_PartyGameListEditCell *cell = [QYCLA_PartyGameListEditCell qyFunc_cellWithTableView:tableView];
    QYCLA_PartyGameModel *model = self.qyParm_gameArrays[indexPath.row];
    cell.titleLabel.text = model.room_game_name;
    cell.titleLabel2.text = model.room_game_detail;
    cell.qyParm_switchBtn.on = [model.selected isEqualToString:@"Y"];



    cell.qyParm_switchBtn.tag = indexPath.row;
    [cell.qyParm_switchBtn addTarget:self action:@selector(switchAction:) forControlEvents:UIControlEventValueChanged];
    cell.qyParm_deleteBtn.selected = model.deleteSelect;
    cell.qyParm_deleteBtn.tag = indexPath.row;
    [cell.qyParm_deleteBtn addTarget:self action:@selector(cellTouchDelete:) forControlEvents:UIControlEventTouchUpInside];
    if (self.isEdit && ![model.type isEqualToString:kHMD("config")]) {

        cell.qyParm_deleteBtn.whc_Width(kScaleWidth(20));
    }else{
        cell.qyParm_deleteBtn.whc_Width(0);
    }
    return cell;
}
- (void)cellTouchDelete:(UIButton *)sender {
    sender.selected = !sender.selected;
    QYCLA_PartyGameModel *model = self.qyParm_gameArrays[sender.tag];
    model.deleteSelect = sender.selected;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_PartyGameModel *model = self.qyParm_gameArrays[indexPath.row];
    if (!self.isEdit && ![model.type isEqualToString:kHMD("config")]) {

        QYCLA_PartyGameEditVC *vc = [QYCLA_PartyGameEditVC new];
        vc.roomId = self.roomId;
        vc.qyParm_requestKey = kHMD("game_id");

        vc.gameId = model.room_game_id;
        vc.title1 = model.room_game_name;
        vc.title2 = model.room_game_detail;

        MJWeakSelf
        vc.reloadData = ^{
            [weakSelf getData];
        };
        [self.navigationController pushViewController:vc animated:true];
    }
}

- (void)switchAction:(UISwitch *) s1 {
    NSInteger row = s1.tag;
    QYCLA_PartyGameModel *model = self.qyParm_gameArrays[row];
    model.selected = s1.on?@"Y":@"N";



    if (!self.needChange) {
        self.needChange = true;
    }
 }

- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    if (!self.needChange) {
        return;
    }
    self.needChange = false;
    NSMutableArray *arr1 = [NSMutableArray array];
    NSMutableArray *arr2 = [NSMutableArray array];
    for (QYCLA_PartyGameModel *model in self.qyParm_gameArrays) {
        if ([model.selected isEqualToString:@"Y"]) {



            if ([model.type isEqualToString:kHMD("config")]) {

                [arr1 addObject:model.room_game_config_id];
            }else{
                [arr2 addObject:model.room_game_id];
            }
        }
    }
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/saveRoomGameMethod") pamameters:@{@"room_id":self.roomId,kHMD("room_game_id"):[arr2 componentsJoinedByString:@","],kHMD("room_game_config_id"):[arr1 componentsJoinedByString:@","]} qySucHandler:^(id  _Nonnull responseObject) {



    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];

}
- (NSArray *)qyParm_gameArrays{
    if (!_qyParm_gameArrays) {
        _qyParm_gameArrays = @[];
    }
    return _qyParm_gameArrays;
}




@end
