
#import "QYCLA_HS_MyDecorateListController.h"

@interface QYCLA_HS_MyDecorateListController ()<UITableViewDelegate, UITableViewDataSource>

@property(nonatomic, strong)UITableView *tableView;

@end

@implementation QYCLA_HS_MyDecorateListController


- (void)viewDidLoad {
    [super viewDidLoad];
}

-(void)configUI{
    [super configUI];
    
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)requestData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = [self getCategoryStr];

    parameters[@"page"] = @"1";

    parameters[kHMD("pagesize")] = @"100";

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/ornament/ownerList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSString *key = [NSString stringWithFormat:@"user_%@",[self getCategoryStr]];
        if (self.cate == HSDecorationCateTitle) {
            key = [key stringByAppendingString:kHMD("_id")];

        }
        if ([data containsObjectForKey:key]) {
            
            NSDictionary *dic = [data objectForKey:key];
            
            if ([dic containsObjectForKey:kHMD("ornament_id")]) {

                self.currentDecorationId = [dic objectForKey:kHMD("ornament_id")];

            }
            
            
        }
        
        
        NSArray *list = [data valueForKey:@"list"];


        
        self.dataArray = [[NSArray yy_modelArrayWithClass:[QYCLA_MyDecorationDetailModel class] json:list.yy_modelToJSONString] mutableCopy];
        if (self.dataArray.count == 0) {
            self.tableView.backgroundView = self.emptyView;
        }else{
            self.tableView.backgroundView = nil;
        }
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        } qyParm_endRefresh:^{
            [self.tableView.mj_footer endRefreshing];
            [self.tableView.mj_header endRefreshing];
        } showLoading:NO];
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataArray.count;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(116.0);
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_HS_MyDecorateListCell *cell = [tableView dequeueReusableCellWithIdentifier:kMyDecorateListCell];
    if (!cell) {
        cell = [[QYCLA_HS_MyDecorateListCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:kMyDecorateListCell];
    }
    cell.currentDecorationId = self.currentDecorationId;
    cell.model = self.dataArray[indexPath.row];
    MJWeakSelf
    [cell setEffectiveConfirm:^{
        [weakSelf effectDecoration:weakSelf.dataArray[indexPath.row]];
    }];
    return cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
}

-(UITableView *)tableView{
    if (!_tableView) {
        _tableView = [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.backgroundColor = kBackgroundColor;
    }
    return _tableView;
}

@end
