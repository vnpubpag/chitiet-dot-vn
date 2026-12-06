<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC49-GNDDD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<!-- mới -->
				<tr>
					<td class="align-c" colspan="3" style="width:82%">
						<b>PHỤ LỤC</b>
					</td>
					<td style="width:18% vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>(<i>
									<xsl:value-of select="$moTaBieuMau"/>
								</i>)
                    </div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL1"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
						</i>
					</td>
				</tr>
				<!-- end -->
	<!-- <tr><td class="align-c"><i>Cho năm tài chính kết thúc ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd')"/>  tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'yyyy')"/></i></td>
		</tr>		-->
		
		
				<tr>
					<td class="align-c" colspan="3">
					
						<b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/> </b>
					</td>
				</tr>
				
				
				<tr>
					<td class="align-l">
						<b>[01] Tên người nộp thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						<b>[02] Mã số thuế: </b> <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC49">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>Lập bảng</b><br/>(Ký, họ tên) 
								
									<br/><xsl:value-of select="$tkchinh/PhanKy/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>Kế toán trưởng </b><br/>(Ký,  họ tên) 
								
									<br/><xsl:value-of select="$tkchinh/PhanKy/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'yyyy')"/></i><br/>
									<b>Người đại diện theo pháp luật
</b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><xsl:value-of select="$tkchinh/PhanKy/giamDoc"/>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành theo Thông tư số 49/2014/TT-NHNN ngày 31/12/2014'"/>
		<xsl:variable name="ghiChuPL2" select="'(Dạng đầy đủ)'"/>
<!-- LƯU CHUYỂN TIỀN TỆ TRỰC TIẾP  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTTTT">	
	<xsl:variable name="pluc02" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTTTT"/>
	<xsl:call-template name="tkhaiHeader-plucBCTC49-GNDDD">
		<xsl:with-param name="mauTKhai" select="'B04a/TCTD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO LƯU CHUYỂN TIỀN TỆ (HỢP NHẤT) GIỮA NIÊN ĐỘ '"/>
		<xsl:with-param name="tenPL1" select="'(Theo phương pháp trực tiếp) '"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL2"/>
	  </xsl:call-template>		
	<div class="ndungtkhai_div">
	<div class="content">

    <div class="align-r"><i>Đơn vị tính: triệu đồng VN</i></div><br/>
    
    <table class="tkhai_table">
        <tr>
            <td class="align-c" rowspan="2"><b>STT</b></td>
            <td class="align-c" rowspan="2"><b>Chỉ tiêu </b></td>
            <td class="align-c" rowspan="2"><b>Thuyết minh </b></td>
            <td class="align-c" colspan="2"><b>Lũy kế từ đầu năm đến cuối quý này</b></td>
        </tr>
        <tr>
            <td class="align-c"><b>Năm nay</b></td>
            <td class="align-c"><b>Năm trước</b></td>
        </tr>
        <tr>
			<td class="align-c" colspan="2">(1)</td>
			<td class="align-c">(2)</td>
			<td class="align-c">(3)</td>
			<td class="align-c">(4)</td>
		</tr>
        <tr>
            <td class="align-c"><b>I</b></td>
            <td><b>Lưu chuyển tiền thuần từ hoạt động kinh doanh</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ctI_tMinh"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_nNay)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_nTruoc)"/></b></td>
        </tr>
        <tr>
            <td class="align-l" colspan="2"><b>Lưu chuyển tiền từ hoạt động đầu tư</b></td>
            <td><b/></td>
            <td class="align-l"><b/></td>
            <td class="align-r"><b/></td>
        </tr>
        <tr>
            <td class="align-c">01</td>
            <td>Mua sắm tài sản cố định (*)</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctI_1_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_1_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_1_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">02</td>
            <td>Tiền thu từ thanh lý, nhượng bán TSCĐ</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctI_2_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_2_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_2_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">03</td>
            <td>Tiền chi từ thanh lý, nhượng bán TSCĐ (*)</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctI_3_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_3_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_3_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">04</td>
            <td>Mua sắm bất động sản đầu tư (*)</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctI_4_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_4_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_4_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">05</td>
            <td>Tiền thu từ bán, thanh lý bất động sản đầu tư</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctI_5_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_5_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_5_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">06</td>
            <td>Tiền chi ra do bán, thanh lý bất động sản đầu tư (*)</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctI_6_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_6_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_6_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">07</td>
            <td>Tiền chi đầu tư, góp vốn vào các đơn vị khác (Chi đầu tư mua công ty con, góp vốn liên doanh, liên kết, và các khoản đầu tư dài hạn khác) (*)</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctI_7_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_7_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_7_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">08</td>
            <td>Tiền thu đầu tư, góp vốn vào các đơn vị khác (Thu bán, thanh lý công ty con, góp vốn liên doanh, liên kết, các khoản đầu tư dài hạn khác)</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctI_8_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_8_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_8_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">09</td>
            <td>Tiền thu cổ tức và lợi nhuận được chia từ các khoản đầu tư, góp vốn dài hạn</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctI_9_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctI_9_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctI_9_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c"><b>II</b></td>
            <td><b>Lưu chuyển tiền thuần từ hoạt động đầu tư</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ctII_tMinh"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctII_nNay)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctII_nTruoc)"/></b></td>
        </tr>
        <tr>
            <td class="align-l" colspan="2"><b>Lưu chuyển tiền từ hoạt động tài chính</b></td>
            <td><b/></td>
            <td class="align-l"><b/></td>
            <td class="align-r"><b/></td>
        </tr>
        <tr>
            <td class="align-c">01</td>
            <td>Tăng vốn cổ phần từ góp vốn và/hoặc phát hành cổ phiếu</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctII_1_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctII_1_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctII_1_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">02</td>
            <td>Tiền thu từ phát hành giấy tờ có giá dài hạn có đủ điều kiện tính vào vốn tự có và các khoản vốn vay dài hạn khác</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctII_2_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctII_2_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctII_2_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">03</td>
            <td>Tiền chi thanh toán giấy tờ có giá dài hạn có đủ điều kiện tính vào vốn tự có và các khoản vốn vay dài hạn khác (*)</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctII_3_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctII_3_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctII_3_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">04</td>
            <td>Cổ tức trả cho cổ đông, lợi nhuận đã chia (*)</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctII_4_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctII_4_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctII_4_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">05</td>
            <td>05	Tiền chi ra mua cổ phiếu quỹ (*)</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctII_5_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctII_5_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctII_5_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c">06</td>
            <td>Tiền thu được do bán cổ phiếu quỹ</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ctII_6_tMinh"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctII_6_nNay)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctII_6_nTruoc)"/></td>
        </tr>
        <tr>
            <td class="align-c"><b>III</b></td>
            <td><b>Lưu chuyển tiền thuần từ hoạt động tài chính</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ctIII_tMinh"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctIII_nNay)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctIII_nTruoc)"/></b></td>
        </tr>
        <tr>
            <td class="align-c"><b>IV</b></td>
            <td><b>Lưu chuyển tiền thuần trong kỳ</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ctIV_tMinh"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctIV_nNay)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctIV_nTruoc)"/></b></td>
        </tr>
        <tr>
            <td class="align-c"><b>V</b></td>
            <td><b>Tiền và các khoản tương đương tiền tại thời điểm đầu kỳ</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ctV_tMinh"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctV_nNay)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctV_nTruoc)"/></b></td>
        </tr>
        <tr>
            <td class="align-c"><b>VI</b></td>
            <td><b>Điều chỉnh ảnh hưởng của thay đổi tỷ giá</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ctVI_tMinh"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctVI_nNay)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctVI_nTruoc)"/></b></td>
        </tr>
        <tr>
            <td class="align-c"><b>VII</b></td>
            <td><b>Tiền và các khoản tương đương tiền tại thời điểm cuối kỳ</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ctVII_tMinh"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ctVII_nNay)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ctVII_nTruoc)"/></b></td>
        </tr>
        
</table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  
<xsl:call-template name="tkhaiFooter-BCTC49">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>

</xsl:template>		
</xsl:stylesheet>