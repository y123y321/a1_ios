
#import "QYCLA_WQWRotaryExcSubVC.h"
#import "QYCLA_WQWRotaryExcCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWRotaryModel.h"


@interface QYCLA_WQWRotaryExcSubVC ()<UITableViewDelegate,UITableViewDataSource>

@property(nonatomic, strong) UITableView *tableView;

@end

@implementation QYCLA_WQWRotaryExcSubVC

- (void)viewDidLoad {
    [super viewDidLoad];

    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.delegate = self;
    tableView.dataSource = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.backgroundColor = [UIColor clearColor];
    tableView.showsVerticalScrollIndicator = false;
    [tableView registerClass:[QYCLA_WQWRotaryExcCell class] forCellReuseIdentifier:kHMD("cell")];

    [self.view addSubview:tableView];
    self.tableView = tableView;
    [tableView whc_AutoSize:0 top:0 right:0 bottom:0];
}

- (void)setDataArray:(NSArray *)dataArray{
    _dataArray = dataArray;
    [self.tableView reloadData];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(105);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"cell";
    QYCLA_WQWRotaryExcCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_WQWRotaryExcCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    [cell setModel:self.dataArray[indexPath.row]];
    cell.countImg.image = kIMAGEMake(self.isLeft?kHMD("rot_suip1"):kHMD("rot_suip2"));

    cell.backgroundColor = [UIColor clearColor];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    GiftPatchData *model = self.dataArray[indexPath.row];
    if (self.clickCell) {
        self.clickCell(model, self.isLeft);
    }
}


- (UIView *)listView{
    return self.view;
}






@end
