//
//  FormulaListController.m
//  MacroEcon
//
//  Created by Michael Spade on 4/16/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import "FormulaListController.h"
#import "CustomBackground.h"
#import "DetailFormulaController.h"
#import "FormulaCell.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface FormulaListController ()<GADBannerViewDelegate>
{
    NSArray *formulaNameList;
    NSArray *formulaList;
    NSArray *formulaDescription;
}
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation FormulaListController


- (void)viewDidLoad
{
    [super viewDidLoad];
    
    self.tableView.rowHeight = 66.0;
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    self.tableView.separatorColor = [UIColor clearColor];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
    formulaNameList = [NSArray arrayWithObjects:
                       NSLocalizedString(@"Average Tax Rate",@"Average Tax Rate"),
                       NSLocalizedString(@"Consumer Price Index",@"Consumer Price Index"),
                       NSLocalizedString(@"Consumer Surplus",@"Consumer Surplus"),
                       NSLocalizedString(@"Cross-price Elasticity of Demand",@"Cross-price Elasticity of Demand"),
                       NSLocalizedString(@"Future Money Value",@"Future Money Value"),
                       NSLocalizedString(@"Gross Domestic Product",@"Gross Domestic Product"),
                       NSLocalizedString(@"Gross Domestic Product",@"Gross Domestic Product"),
                       NSLocalizedString(@"GDP Deflator",@"GDP Deflator"),
                       NSLocalizedString(@"Gross National Income",@"Gross National Income"),
                       NSLocalizedString(@"Income Elasticity of Demand",@"Income Elasticity of Demand"),
                       NSLocalizedString(@"Inflation Rate",@"Inflation Rate"),
                       NSLocalizedString(@"Labor Force",@"Labor Force"),
                       NSLocalizedString(@"Labor Force Participation Rate",@"Labor Force Participation Rate"),
                       NSLocalizedString(@"Marginal Tax Rate",@"Marginal Tax Rate"),
                       NSLocalizedString(@"Net Foreign Investment",@"Net Foreign Investment"),
                       NSLocalizedString(@"Net National Income",@"Net National Income"),
                       NSLocalizedString(@"Nominal Interest Rate",@"Nominal Interest Rate"),
                       NSLocalizedString(@"Percent Change",@"Percent Change"),
                       NSLocalizedString(@"Present Money Value",@"Present Money Value"),
                       NSLocalizedString(@"Price Elasticity of Demand",@"Price Elasticity of Demand"),
                       NSLocalizedString(@"Price Elasticity of Supply",@"Price Elasticity of Supply"),
                       NSLocalizedString(@"Producer Surplus",@"Producer Surplus"),
                       NSLocalizedString(@"Quantity Equation",@"Quantity Equation"),
                       NSLocalizedString(@"Real Exchange Rate",@"Real Exchange Rate"),
                       NSLocalizedString(@"Real Interest Rate",@"Real Interest Rate"),
                       NSLocalizedString(@"Rule of 70",@"Rule of 70"),
                       NSLocalizedString(@"Saving",@"Saving"),
                       NSLocalizedString(@"Slope",@"Slope"),
                       NSLocalizedString(@"Total Surplus",@"Total Surplus"),
                       NSLocalizedString(@"Unemployment Rate",@"Unemployment Rate"),
                       NSLocalizedString(@"Velocity of Money",@"Velocity of Money"),nil];
    formulaList = [NSArray arrayWithObjects:
                   
                   @"AT = (T / I)*100",@"CP = (BC / BB)*100",@"CS = V – P",@"D = ΔQ1 / ΔP2",@"F = P(1 + I)^N",@"Y = C + I + G + NX",@"Y = W+R+I+P+SA",@"YD = ( NY / RY)*100",@"GNI = Y + PI",@"D = ΔQ / ΔI",
                   
                   @"IR = ((CC-CL) / CL)*100",@"LF = E + U",@"PR = (L / P)*100",@"MT = (ΔT / ΔI)*100",@"NFI = NX",@"NNI = GNI - D",@"N = R + I",@"PC = ((Y2-Y1) / Y1)*100",@"P = F / ((1 + I)^N)",@"D = ΔQ / ΔP",
                   
                   @"S = ΔQ / ΔP",@"PS = R – C",@"(M * V) = (P * Y)",@"R = (N * D) / F",@"RI = NI - I",@"R = 70 / G",@"S = I + NFI",@"S = ΔY / ΔX",@"TS = V – C",@"UR = (U / L)*100",
                   
                   @"V = (P * Y) / M",nil];
    formulaDescription = [NSArray arrayWithObjects:
                          NSLocalizedString(@"AT = Average Tax Rate \r T = Total Taxes Paid \r I = Income",@"AT = Average Tax Rate \r T = Total Taxes Paid \r I = Income"),
                          NSLocalizedString(@"CP = Consumer Price Index \r BC = Basket Cost (Current) \r BB = Basket Cost (Base)",@"CP = Consumer Price Index \r BC = Basket Cost (Current) \r BB = Basket Cost (Base)"),
                          NSLocalizedString(@"CS = Consumer Surplus \r V = Value to Buyers \r P = Amount Paid by Buyers",@"CS = Consumer Surplus \r V = Value to Buyers \r P = Amount Paid by Buyers"),
                          NSLocalizedString(@"D = Cross P. Elasticity of Demand \r ΔQ = % Δ in Quantity D. of Good 1 \r ΔP = % Δ in the Price of Good 2",@"D = Cross P. Elasticity of Demand \r ΔQ = % Δ in Quantity D. of Good 1 \r ΔP = % Δ in the Price of Good 2"),
                          NSLocalizedString(@"F = Future Value \r P = Present Value \r I = Interest Rate \r N = Number of Time Periods",@"F = Future Value \r P = Present Value \r I = Interest Rate \r N = Number of Time Periods"),
                          NSLocalizedString(@"Y = Gross Domestic Product \r C = Consumer Spending \r I = Investments \r G = Government Purchases \r NX = Net Exports",@"Y = Gross Domestic Product \r C = Consumer Spending \r I = Investments \r G = Government Purchases \r NX = Net Exports"),
                          NSLocalizedString(@"Y = Gross Domestic Product \r W = Wages \r R = Rent \r I = Interest \r P = Profits \r SA = Statistical Adjustments",@"Y = Gross Domestic Product \r W = Wages \r R = Rent \r I = Interest \r P = Profits \r SA = Statistical Adjustments"),
                          NSLocalizedString(@"YD = GDP Deflator \r NY = Nominal GDP \r RY = Real GDP",@"YD = GDP Deflator \r NY = Nominal GDP \r RY = Real GDP"),
                          NSLocalizedString(@"GNI = Gross National Income \r Y = Gross Domestic Product \r PI = Net Property Income Abroad",@"GNI = Gross National Income \r Y = Gross Domestic Product \r PI = Net Property Income Abroad"),
                          NSLocalizedString(@"D = Income Elasticity of Demand \r ΔQ = % Δ in Quantity Demand \r ΔI = % Δ in Income",@"D = Income Elasticity of Demand \r ΔQ = % Δ in Quantity Demand \r ΔI = % Δ in Income"),
                          NSLocalizedString(@"IR = Inflation Rate \r CC = CPI (Current Year) \r CL = CPI (Last Year)",@"IR = Inflation Rate \r CC = CPI (Current Year) \r CL = CPI (Last Year)"),
                          NSLocalizedString(@"LF = Labor Force \r E = Employed \r U = Unemployed",@"LF = Labor Force \r E = Employed \r U = Unemployed"),
                          NSLocalizedString(@"PR = LF Participation Rate \r L = Labor Force \r P = Adult Population",@"PR = LF Participation Rate \r L = Labor Force \r P = Adult Population"),
                          NSLocalizedString(@"MT = Marginal Tax Rate \r ΔT = Change in Total Taxes Paid \r ΔI = Change in Income",@"MT = Marginal Tax Rate \r ΔT = Change in Total Taxes Paid \r ΔI = Change in Income"),
                          NSLocalizedString(@"NFI = Net Foreign Investment \r NX = Net Exports",@"NFI = Net Foreign Investment \r NX = Net Exports"),
                          NSLocalizedString(@"NNI = Net National Income \r GNI = Gross National Income \r D =Depreciation",@"NNI = Net National Income \r GNI = Gross National Income \r D =Depreciation"),
                          NSLocalizedString(@"N = Nominal Interest Rate \r R = Real Interest Rate \r I = Inflation Rate",@"N = Nominal Interest Rate \r R = Real Interest Rate \r I = Inflation Rate"),
                          NSLocalizedString(@"PC = Percent Change \r Y2 = Year 2 \r Y1 = Year 1",@"PC = Percent Change \r Y2 = Year 2 \r Y1 = Year 1"),
                          NSLocalizedString(@"P = Present Value \r F = Future Value \r I = Interest Rate \r N = Number of Time Periods",@"P = Present Value \r F = Future Value \r I = Interest Rate \r N = Number of Time Periods"),
                          NSLocalizedString(@"D = Price Elasticity of Demand \r ΔQ = % Δ in Quantity Demand \r ΔP = % Δ in Price",@"D = Price Elasticity of Demand \r ΔQ = % Δ in Quantity Demand \r ΔP = % Δ in Price"),
                          NSLocalizedString(@"S = Price Elasticity of Supply \r ΔQ = % Δ in Quantity Supplied \r ΔP = % Δ in Price",@"S = Price Elasticity of Supply \r ΔQ = % Δ in Quantity Supplied \r ΔP = % Δ in Price"),
                          NSLocalizedString(@"PS = Producer Surplus \r R = Amount Received by Sellers \r C = Cost of Sellers",@"PS = Producer Surplus \r R = Amount Received by Sellers \r C = Cost of Sellers"),
                          NSLocalizedString(@"M = Quantity of Money \r V = Velocity of Money \r P = Price of Output \r Y = Amount of Output",@"M = Quantity of Money \r V = Velocity of Money \r P = Price of Output \r Y = Amount of Output"),
                          NSLocalizedString(@"R = Real Exchange Rate \r N = Nominal Exchange Rate \r D = Domestic Price \r F = Foreign Price",@"R = Real Exchange Rate \r N = Nominal Exchange Rate \r D = Domestic Price \r F = Foreign Price"),
                          NSLocalizedString(@"RI = Real Interest Rate \r NI = Nominal Interest Rate \r I = Inflation",@"RI = Real Interest Rate \r NI = Nominal Interest Rate \r I = Inflation"),
                          NSLocalizedString(@"R = Rule of 70 \r G = Rate of Growth",@"R = Rule of 70 \r G = Rate of Growth"),
                          NSLocalizedString(@"S = Saving \r I = Domestic Investment \r NFI = Net Foreign Investment",@"S = Saving \r I = Domestic Investment \r NFI = Net Foreign Investment"),
                          NSLocalizedString(@"S = Slope \r ΔY = Change In Y \r ΔX = Change In X",@"S = Slope \r ΔY = Change In Y \r ΔX = Change In X"),
                          NSLocalizedString(@"TS = Total Surplus \r V = Value to Buyers \r C = Cost of Sellers",@"TS = Total Surplus \r V = Value to Buyers \r C = Cost of Sellers"),
                          NSLocalizedString(@"UR = Unemployment Rate \r U = Unemployed \r L = Labor Force",@"UR = Unemployment Rate \r U = Unemployed \r L = Labor Force"),
                          NSLocalizedString(@"V = Velocity of Money \r P = Price Level \r Y = Quantity of Output \r M = Quantity of Money",@"V = Velocity of Money \r P = Price Level \r Y = Quantity of Output \r M = Quantity of Money"), nil];
    

    self.tableView.delegate = self;
    
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/4221049342";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"d35fa22c9e65b89dbf57479aedde16ab" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;
    
}

-(void)viewWillAppear:(BOOL)animated
{
    if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.MacroEcon.RemoveAds"])
    {
        self.bannerView.hidden = YES;
    }
    else
    {
        self.bannerView.hidden = NO;
    }
}

-(void)viewWillDisappear:(BOOL)animated
{
    self.bannerView.hidden = YES;
}


- (void)adViewDidReceiveAd:(GADBannerView *)bannerView
{
    self.bannerView.hidden = NO;
}

- (void)adView:(GADBannerView *)adView didFailToReceiveAdWithError:(GADRequestError *)error
{
    NSLog(@"adView:didFailToReceiveAdWithError: %@", error.localizedDescription);
    self.bannerView.hidden = YES;
}
- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return [formulaNameList count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *simpleTableIdentifier = @"formulaCell";
    FormulaCell *cell = [tableView dequeueReusableCellWithIdentifier:simpleTableIdentifier];
    
    if (cell == nil) {
        cell = [[FormulaCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:simpleTableIdentifier];
    }
    
    cell.nameLabel.text = [formulaNameList objectAtIndex:indexPath.row];
    
    cell.formulaCellView.layer.cornerRadius = 2;
    cell.formulaCellView.layer.masksToBounds = NO;
    cell.formulaCellView.layer.shadowOffset = CGSizeMake(1, 2);
    cell.formulaCellView.layer.shadowColor = [UIColor blackColor].CGColor;
    cell.formulaCellView.layer.shadowOpacity = 0.2;
    cell.formulaCellView.layer.shadowRadius = 5;
    cell.accessoryType = UITableViewCellAccessoryNone;
    if (@available(iOS 13.0, *)) {
        cell.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        
    }
    return cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([segue.identifier isEqualToString:@"Formula Segue"])
    {
        NSIndexPath *selectedRowIndex = [self.tableView indexPathForSelectedRow];
        DetailFormulaController *detailFormulaController = segue.destinationViewController;
        
        detailFormulaController.formulaNameString = [formulaNameList objectAtIndex:selectedRowIndex.row];
        detailFormulaController.formulaString = [formulaList objectAtIndex:selectedRowIndex.row];
        detailFormulaController.formulaDescriptionString = [formulaDescription objectAtIndex:selectedRowIndex.row];
        
    }
    
    else
    {
        NSLog(@"Unidentified Segue Attempted!");
    }
}





- (void)next:(DetailFormulaController *)controller
{
    NSIndexPath *currentIndex = [self.tableView indexPathForSelectedRow];
    NSIndexPath *nextIndex = [NSIndexPath  indexPathForRow:currentIndex.row+1 inSection:currentIndex.section];
    NSIndexPath *returnPath = [NSIndexPath  indexPathForRow:0 inSection:currentIndex.section];
    NSUInteger tRows = [self.tableView numberOfRowsInSection:0];
    if (nextIndex.row == tRows)
    {
        [self.tableView selectRowAtIndexPath:returnPath animated:YES scrollPosition:UITableViewScrollPositionMiddle];
    }
    else
    {
        [self.tableView selectRowAtIndexPath:nextIndex animated:YES scrollPosition:UITableViewScrollPositionMiddle];
    }
    
    [controller viewDidLoad];
}

- (void)previous:(DetailFormulaController *)controller
{
    NSIndexPath *currentIndex = [self.tableView indexPathForSelectedRow];
    NSIndexPath * previousIndex = [NSIndexPath  indexPathForRow:currentIndex.row-1 inSection:currentIndex.section];
    NSUInteger tRows = [self.tableView numberOfRowsInSection:0];
    NSIndexPath *returnPath = [NSIndexPath  indexPathForRow:tRows-1 inSection:currentIndex.section];
    if (previousIndex.row == -1)
    {
        [self.tableView selectRowAtIndexPath:returnPath animated:YES scrollPosition:UITableViewScrollPositionMiddle];
    }
    else
    {
        
        [self.tableView selectRowAtIndexPath:previousIndex animated:YES scrollPosition:UITableViewScrollPositionMiddle];
    }
    
    [controller viewDidLoad];
    
}



@end

