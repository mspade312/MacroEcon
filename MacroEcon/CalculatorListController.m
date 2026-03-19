//
//  CalculatorListController.m
//  MacroEcon
//
//  Created by Michael Spade on 4/16/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import "CalculatorListController.h"
#import "CustomBackground.h"
#import "DetailCalculatorController.h"
#import "CalculatorCell.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface CalculatorListController ()<GADBannerViewDelegate>
{
    NSArray *formulaNameList;
    NSArray *cell1;
    NSArray *cell2;
    NSArray *cell3;
    NSArray *cell4;
    NSArray *cell5;
    NSArray *totalCell;

    NSArray *rowIndex;
}
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;

@end

@implementation CalculatorListController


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
                       NSLocalizedString(@"Cross-price Elasticity of Demand",@"Cross-price Elasticity of Demand"),
                       NSLocalizedString(@"Gross Domestic Product",@"Gross Domestic Product"),
                       NSLocalizedString(@"Gross Domestic Product",@"Gross Domestic Product"),
                       NSLocalizedString(@"GDP Deflator",@"GDP Deflator"),
                       NSLocalizedString(@"Income Elasticity of Demand",@"Income Elasticity of Demand"),
                       NSLocalizedString(@"Inflation Rate",@"Inflation Rate"),
                       NSLocalizedString(@"Labor Force Participation Rate",@"Labor Force Participation Rate"),
                       NSLocalizedString(@"Marginal Tax Rate",@"Marginal Tax Rate"),
                       NSLocalizedString(@"Percent Change",@"Percent Change"),
                       NSLocalizedString(@"Price Elasticity of Demand",@"Price Elasticity of Demand"),
                       NSLocalizedString(@"Price Elasticity of Supply",@"Price Elasticity of Supply"),
                       NSLocalizedString(@"Real Exchange Rate",@"Real Exchange Rate"),
                       NSLocalizedString(@"Rule of 70",@"Rule of 70"),
                       NSLocalizedString(@"Slope",@"Slope"),
                       NSLocalizedString(@"Unemployment Rate",@"Unemployment Rate"),
                       NSLocalizedString(@"Velocity of Money",@"Velocity of Money"),nil];
    
    cell1 = [NSArray arrayWithObjects:
             NSLocalizedString(@"Total Taxes Paid",@"Total Taxes Paid"),
             NSLocalizedString(@"Current Year Basket",@"Current Year Basket"),
             NSLocalizedString(@"% Δ in Quantity D. of Good 1",@"% Δ in Quantity D. of Good 1"),
             NSLocalizedString(@"Consumer Spending",@"Consumer Spending"),
             NSLocalizedString(@"Wages",@"Wages"),
             NSLocalizedString(@"Nominal GDP",@"Nominal GDP"),
             NSLocalizedString(@"% Δ in Quantity Demand",@"% Δ in Quantity Demand"),
             NSLocalizedString(@"Current Year CPI",@"Current Year CPI"),
             NSLocalizedString(@"Labor Force",@"Labor Force"),
             NSLocalizedString(@"Change In Taxes",@"Change In Taxes"),
             NSLocalizedString(@"Year 2",@"Year 2"),
             NSLocalizedString(@"% Δ in Quantity Demand",@"% Δ in Quantity Demand"),
             NSLocalizedString(@"% Δ in Quantity Supplied",@"% Δ in Quantity Supplied"),
             NSLocalizedString(@"Nominal Exchange Rate",@"Nominal Exchange Rate"),
             NSLocalizedString(@"Rate of Growth",@"Rate of Growth"),
             NSLocalizedString(@"Change In Y",@"Change In Y"),
             NSLocalizedString(@"Unemployed",@"Unemployed"),
             NSLocalizedString(@"Price Level",@"Price Level"),nil];

    cell2 = [NSArray arrayWithObjects:
             NSLocalizedString(@"Income",@"Income"),
             NSLocalizedString(@"Base Year Basket",@"Base Year Basket"),
             NSLocalizedString(@"% Δ in the Price of Good 2",@"% Δ in the Price of Good 2"),
             NSLocalizedString(@"Investments",@"Investments"),
             NSLocalizedString(@"Rent",@"Rent"),
             NSLocalizedString(@"Real GDP",@"Real GDP"),
             NSLocalizedString(@"% Δ in Income",@"% Δ in Income"),
             NSLocalizedString(@"Last Year CPI",@"Last Year CPI"),
             NSLocalizedString(@"Adult Population",@"Adult Population"),
             NSLocalizedString(@"Change In Income",@"Change In Income"),
             NSLocalizedString(@"Year 1",@"Year 1"),
             NSLocalizedString(@"% Δ in Price",@"% Δ in Price"),
             NSLocalizedString(@"% Δ in Price",@"% Δ in Price"),
             NSLocalizedString(@"Domestic Price",@"Domestic Price"),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@"Change In X",@"Change In X"),
             NSLocalizedString(@"Labor Force",@"Labor Force"),
             NSLocalizedString(@"Quantity of Output",@"Quantity of Output"),nil];

    cell3 = [NSArray arrayWithObjects:
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@"Gov. Purchases",@"Gov. Purchases"),
             NSLocalizedString(@"Interest",@"Interest"),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@"Foreign Price",@"Foreign Price"),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@"Quantity of Money",@"Quantity of Money"),nil];

    cell4 = [NSArray arrayWithObjects:
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@"Exports",@"Exports"),
             NSLocalizedString(@"Profits",@"Profits"),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),nil];

    cell5 = [NSArray arrayWithObjects:
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@"Imports",@"Imports"),
             NSLocalizedString(@"Statistical Adjustments",@"Statistical Adjustments"),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),
             NSLocalizedString(@" ",@" "),nil];

    totalCell = [NSArray arrayWithObjects:
                  NSLocalizedString(@"Average Tax Rate",@"Average Tax Rate"),
                                       NSLocalizedString(@"Consumer Price Index",@"Consumer Price Index"),
                                       NSLocalizedString(@"Cross P. Elasticity Demand",@"Cross P. Elasticity Demand"),
                                       NSLocalizedString(@"GDP",@"GDP"),
                                       NSLocalizedString(@"GDP",@"GDP"),
                                       NSLocalizedString(@"GDP Deflator",@"GDP Deflator"),
                                       NSLocalizedString(@"Income Elasticity of Demand",@"Income Elasticity of Demand"),
                                       NSLocalizedString(@"Inflation Rate",@"Inflation Rate"),
                                       NSLocalizedString(@"LFPR",@"LFPR"),
                                       NSLocalizedString(@"Marginal Tax Rate",@"Marginal Tax Rate"),
                                       NSLocalizedString(@"Percent Change",@"Percent Change"),
                                       NSLocalizedString(@"Price Elasticity of Demand",@"Price Elasticity of Demand"),
                                       NSLocalizedString(@"Price Elasticity of Supply",@"Price Elasticity of Supply"),
                                       NSLocalizedString(@"Real Exchange Rate",@"Real Exchange Rate"),
                                       NSLocalizedString(@"Rule of 70",@"Rule of 70"),
                                       NSLocalizedString(@"Slope",@"Slope"),
                                       NSLocalizedString(@"Unemployment Rate",@"Unemployment Rate"),
                                       NSLocalizedString(@"Velocity of Money",@"Velocity of Money"),nil];

    rowIndex = [NSArray arrayWithObjects:@"1",@"2",@"3",@"4",@"5",@"6",@"7",@"8",@"9",@"10",@"11",@"12",@"13",@"14",@"15",@"16",@"17",@"18", nil];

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
    static NSString *simpleTableIdentifier = @"calculatorCell";
    CalculatorCell *cell = [tableView dequeueReusableCellWithIdentifier:simpleTableIdentifier];
    
    if (cell == nil) {
        cell = [[CalculatorCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:simpleTableIdentifier];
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
    if ([segue.identifier isEqualToString:@"Calculator Segue"])
    {
        NSIndexPath *selectedRowIndex = [self.tableView indexPathForSelectedRow];
        DetailCalculatorController *detailCalculatoreController = segue.destinationViewController;
        
        detailCalculatoreController.formulaNameString = [formulaNameList objectAtIndex:selectedRowIndex.row];
        detailCalculatoreController.cell1String = [cell1 objectAtIndex:selectedRowIndex.row];
        detailCalculatoreController.cell2String = [cell2 objectAtIndex:selectedRowIndex.row];
        detailCalculatoreController.cell3String = [cell3 objectAtIndex:selectedRowIndex.row];
        detailCalculatoreController.cell4String = [cell4 objectAtIndex:selectedRowIndex.row];
        detailCalculatoreController.cell5String = [cell5 objectAtIndex:selectedRowIndex.row];
        detailCalculatoreController.totalCellString = [totalCell objectAtIndex:selectedRowIndex.row];
        detailCalculatoreController.rowString = [rowIndex objectAtIndex:selectedRowIndex.row];

    }
    
    else
    {
        NSLog(@"Unidentified Segue Attempted!");
    }
}

@end
