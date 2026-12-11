
#import "QYCLA_PKSearchListVC.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_PKRoomBaseCell.h"
#import "QYCLA_PKListModel.h"

@interface QYCLA_PKSearchListVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,UITextFieldDelegate>

@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) UIImageView *qyParm_titleImgView;

@property (nonatomic, strong) NSMutableArray *dataSource;

@property (strong, nonatomic) UITextField *qyParm_seatchField;

@end

@implementation QYCLA_PKSearchListVC

-(instancetype)init {
   if (self == [super init]) {
       self.backgroundColor = kColor(0x040629);
       kAdd_Observer(kHMD("xz_/canclePop"), self, canleView, nil);


       [self initUI];
       
       
   }
   return self;
}

- (void)initUI {
    
    UIView *searView = [self creatSearView];
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(searView.mas_bottom).offset(5);
        make.left.right.equalTo(self);
        make.height.offset(kScaleWidth(350));
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_seatchField becomeFirstResponder];
    });
}

- (void)setRoomId:(NSString *)roomId {
    _roomId = roomId;
    
    [self initDataSourceSearchContent:@""];



}

- (void)initDataSourceSearchContent:(NSString *)serachContent {
    
    NSString *url = serachContent.isNotBlank ? kHMD("room/pk/search") : kHMD("room/pk/history");

    
    NSMutableDictionary *qyParm_dict = @{}.mutableCopy;
    qyParm_dict[@"room_id"] = self.roomId;


    if (serachContent.isNotBlank) {
        qyParm_dict[kHMD("search_key")] = serachContent;

    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {
        
        NSArray *list = responseObject[@"d"][@"list"];



        
        [self.dataSource removeAllObjects];
        [self.dataSource addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_PKListModel class] json:list.yy_modelToJSONString]];
        
        if (serachContent.isNotBlank && list.count <= 0) {
            [self initDataSourceSearchContent:@""];



        }
        
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
    } showLoading:true];
    
}

- (void)invtieNetAction:(XZPKType)type qyParm_pkModel:(QYCLA_PKListModel *)model {

    NSString *url = type == XZPKTypeInvite ? kHMD("room/pk/sendInvite") : type == XZPKTypeRefuse ? kHMD("room/pk/refuseInvite") : kHMD("room/pk/getInvite");

    
    NSMutableDictionary *qyParm_dict = @{}.mutableCopy;
    qyParm_dict[@"room_id"] = self.roomId;


    if (type == XZPKTypeInvite) {
        qyParm_dict[@"category"] = kHMD("select");


        qyParm_dict[kHMD("to_room_id")] = model.room_id;

    } else {
        qyParm_dict[kHMD("room_pk_invite_id")] = model.room_pk_invite_id;

    }

    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:url pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {
        
        if (type == XZPKTypeInvite) {
            model.in_invite_flg = @"Y";



            [weakSelf.tableView reloadData];
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } qyParm_endRefresh:^{
        
    } showLoading:true];

}




- (void)canleView {
    
    if (self.qyParm_seatchField.isEditing) {
        [self.qyParm_seatchField resignFirstResponder];
    } else {
        [self qyFunc_dismissAnimated:true completion:nil];
    }
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    MJWeakSelf;
    QYCLA_PKRoomBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZPKRoomBaseCell")];

    cell.type = 0;
    cell.listModel = self.dataSource[indexPath.row];
    cell.qyParm_pkCilkAction = ^(XZPKType pkType, QYCLA_PKListModel * _Nonnull listModel) {
        [weakSelf invtieNetAction:pkType qyParm_pkModel:listModel];
    };
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count;
}


- (UIView *)creatSearView {
    
    UIView *view = [[UIView alloc] init];
    view.backgroundColor = kRGBColor(0x676A9B, 0.3);
    [self addSubview:view];
    
    
    UITextField *qyParm_seatchField = [[UITextField alloc] init];
    qyParm_seatchField.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kRGBColor(0xffffff, 0.5)} text:@"搜索房间ID、名称"];

    qyParm_seatchField.textColor = kWhiteColor;

    qyParm_seatchField.clearButtonMode = UITextFieldViewModeWhileEditing;
    qyParm_seatchField.returnKeyType = UIReturnKeySearch;
    qyParm_seatchField.delegate = self;
    self.qyParm_seatchField = qyParm_seatchField;
    
    UIImageView *search = [[UIImageView alloc] initWithImage:kIMAGEMake(@"pk_search")];

    UIView *tmpview = [[UIView alloc]initWithFrame:CGRectMake(0, 0, 22, kScaleWidth(20))];
    [tmpview addSubview:search];
    search.frame = CGRectMake(0, kScaleWidth(2), kScaleWidth(16), kScaleWidth(16));

    qyParm_seatchField.leftView = tmpview;
    qyParm_seatchField.leftViewMode = UITextFieldViewModeAlways;
    [view addSubview:qyParm_seatchField];
    
    [qyParm_seatchField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.equalTo(view);
        make.left.offset(kScaleWidth(kMargin15));
        make.right.offset(kScaleWidth(-kMargin15));
    }];
    
    [view mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kMargin15);
        make.left.offset(kScaleWidth(kMargin15));
        make.right.offset(kScaleWidth(-kMargin15));
        make.height.offset(kScaleWidth(28));
    }];
    
    kCornerViewBorderRadius(view, kScaleWidth(14), 0, [UIColor clearColor]);
    
    return view;
}

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.emptyDataSetSource = self;
        _tableView.rowHeight = kScaleWidth(70);
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.showsVerticalScrollIndicator = false;
        _tableView.showsHorizontalScrollIndicator = false;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 20)];
        [_tableView registerClass:[QYCLA_PKRoomBaseCell class] forCellReuseIdentifier:kHMD("XZPKRoomBaseCell")];

        _tableView.backgroundColor = [UIColor clearColor];
        MJWeakSelf;
        _tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
            [weakSelf initDataSourceSearchContent:@""];



        }];
        
        [self addSubview:self.tableView];
    }
    return _tableView;
}

- (void)search {
    
    if (self.qyParm_seatchField.text.length <= 0) {
        [Toast showTipsViewWithString:@"不要输入空内容~" withView:self];
        return;
    }
    
    [self.qyParm_seatchField resignFirstResponder];
    
    [self initDataSourceSearchContent:self.qyParm_seatchField.text];
    
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(nonnull NSString *)string {
    if([string isEqualToString:@"\n"]){



        [self search];
        return false;
    }
    return true;
}


- (CGFloat)cornerRadius {
    return 0;
}

- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(380));
}

- (PanModalHeight)shortFormHeight {
    return [self longFormHeight];
}

- (BOOL)anchorModalToLongForm {
    return NO;
}

- (BOOL)showDragIndicator {
    return NO;
}

- (BOOL)allowsTapBackgroundToDismiss {
    return NO;
}

- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint loc = [panGestureRecognizer locationInView:self];
    return !CGRectContainsPoint(self.frame, loc);
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂无搜索到~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *attributedString = [[NSMutableDictionary alloc]init];
    [attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}

- (NSMutableArray *)dataSource {
    if (!_dataSource) {
        _dataSource = @[].mutableCopy;
    }
    return _dataSource;
}

@end
