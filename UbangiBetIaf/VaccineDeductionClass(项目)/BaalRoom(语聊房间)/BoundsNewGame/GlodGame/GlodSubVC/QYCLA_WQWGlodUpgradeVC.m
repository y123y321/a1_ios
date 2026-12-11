
#import "QYCLA_WQWGlodUpgradeVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWGlodUpgradeCell.h"
#import "QYCLA_WQWNewGameModel.h"

@interface QYCLA_WQWGlodUpgradeVC ()<UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property(nonatomic, weak) UITableView *tableView;
@property(nonatomic, strong) NSArray *dataArray;
@end

@implementation QYCLA_WQWGlodUpgradeVC

- (void)viewDidLoad {
    [super viewDidLoad];
    WAlchemyItems *model = [WAlchemyItems new];
    model.isNull = true;
    model.selected = true;
    WAlchemyItems *model2 = [WAlchemyItems new];
    model2.isNull = true;
    WAlchemyItems *model23 = [WAlchemyItems new];
    model23.isNull = true;
    self.dataArray = @[model,model2,model23];
    
    self.selected_alchemy_gift_setting_id = @"";

    [self setupUI];
}

- (void)listDidAppear{
    if (self.dataArray.count == 0) {
        [self qyFunc_getData];
    }else{
        WAlchemyItems *model = self.dataArray[0];
        if (model.isNull) {
            [self qyFunc_getData];
        }
    }
}


- (void)qyFunc_getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getAlchemyListPage:@{@"room_id":self.room_id,kHMD("alchemy_type"):@"2"} qySucHandler:^(id  _Nonnull result) {

        NSArray *list = [result objectForKey:kHMD("alchemyItems")];

        if (list.count > 0) {
            weakSelf.dataArray = [NSArray yy_modelArrayWithClass:[WAlchemyItems class] json:[list yy_modelToJSONString]];
            
            if (!weakSelf.selected_alchemy_gift_setting_id.isNotBlank) {
                WAlchemyItems *model = weakSelf.dataArray[0];
                model.selected = true;
                weakSelf.selected_alchemy_gift_setting_id = model.alchemy_gift_setting_id;
                weakSelf.selectModel = model;
            }else{
                for (WAlchemyItems *model in weakSelf.dataArray) {
                    if ([model.alchemy_gift_setting_id isEqualToString:weakSelf.selected_alchemy_gift_setting_id]) {
                        model.selected = true;
                        weakSelf.selectModel = model;
                        weakSelf.selected_alchemy_gift_setting_id = model.alchemy_gift_setting_id;
                        break;
                    }
                }
            }
            [weakSelf.tableView reloadData];
        }
        if (weakSelf.backData) {
            weakSelf.backData([result objectForKey:kHMD("rule")], [[result objectForKey:kHMD("alchemyGiftConsumables")]objectForKey:kHMD("own_material")]);

        }
        if (weakSelf.backArrayData) {
            weakSelf.backArrayData(weakSelf.dataArray);
        }
    } qyParm_endRefresh:^{
    } tableView:self.tableView];
}


- (void)setupUI {
    UITableView *table = [UITableView new];
    table.backgroundColor = [UIColor clearColor];
    table.delegate = self;
    table.dataSource = self;
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.showsVerticalScrollIndicator = false;;
    [self.view addSubview:table];
    [table whc_AutoSize:0 top:0 right:0 bottom:0];

    self.tableView = table;
    table.tableFooterView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(45))];
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(230);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"cell";
    QYCLA_WQWGlodUpgradeCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_WQWGlodUpgradeCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.backgroundColor = [UIColor clearColor];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    [cell qyFunc_setModel:self.dataArray[indexPath.row]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    __block NSInteger index = 0;
    [self.dataArray enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (((WAlchemyItems*)obj).selected) {
            index = idx;
            *stop = true;
        }
    }];
    if (index == indexPath.row) {
        return;
    }
    WAlchemyItems *model = self.dataArray[index];
    model.selected = false;

    WAlchemyItems *model2 = self.dataArray[indexPath.row];
    model2.selected = true;
    self.selected_alchemy_gift_setting_id = model2.alchemy_gift_setting_id;
    self.selectModel = model2;

    [tableView reloadRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:index inSection:0],[NSIndexPath indexPathForRow:indexPath.row inSection:0]] withRowAnimation:(UITableViewRowAnimationNone)];
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
        
    }
}

- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}

@end
