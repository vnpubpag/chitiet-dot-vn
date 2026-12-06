<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC49">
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
	<tr><td class="align-c"><i>Cho năm tài chính kết thúc ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd')"/>  tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'yyyy')"/></i></td>
		</tr>		
		
		<!--
				<tr>
					<td class="align-c" colspan="3">
					
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				-->
				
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
		<xsl:variable name="ghiChuPL2" select="'(Theo phương pháp gián tiếp) (*)'"/>
<!-- LƯU CHUYỂN TIỀN TỆ GIÁN TIẾP  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTTGT">	
	<xsl:variable name="pluc03" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTTGT"/>	
		<xsl:call-template name="tkhaiHeader-plucBCTC49">
		<xsl:with-param name="mauTKhai" select="'B04/TCTD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO LƯU CHUYỂN TIỀN TỆ (HỢP NHẤT)'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL2"/>
	  </xsl:call-template>
	<div class="ndungtkhai_div">
	<div class="content">
    <div class="align-r"><i>Đơn vị tiền: triệu đồng VN</i></div><br/>
    
    <table class="tkhai_table">
        <tr>            <td class="align-c"><b>STT</b></td>
            <td class="align-c"><b>Chỉ tiêu </b></td>

            <td class="align-c"><b>Thuyết minh </b></td>
            <td class="align-c"><b>Năm nay </b></td>
            <td class="align-c"><b>Năm trước </b></td>
        </tr>
<tr>
			<td class="align-c">(1)</td>
			<td class="align-c">(2)</td>
			<td class="align-c">(3)</td>
			<td class="align-c">(4)</td>
			<td class="align-c">(5)</td>
		</tr>
        <tr>            
            <td colspan="2"><b>Lưu chuyển tiền từ hoạt động kinh doanh</b> </td>
            <td/>
            <td/>
            <td/>
        </tr>
        <tr>   <td class="align-c">01</td>
            <td>Lợi nhuận trước thuế</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct01_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct01_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct01_nNgoai"/></td>
        </tr>
    <tr>            
            <td colspan="2"><b><i>Điều chỉnh cho các khoản:</i></b> </td>
            <td/>
            <td/>
            <td/>
        </tr>
        <tr><td class="align-c">02</td>
            <td>Khấu hao TSCĐ, bất động sản đầu tư</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct02_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct02_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct02_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">03</td>
            <td>Dự phòng rủi ro tín dụng, giảm giá, đầu tư tăng thêm/ (hoàn nhập) trong năm</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct03_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct03_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct03_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">04</td>
            <td>Lãi và phí phải thu trong kỳ (thực tế chưa thu)(*)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct04_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct04_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct04_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">05</td>
            <td>Lãi và phí phải trả trong kỳ (thực tế chưa trả)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct05_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct05_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct05_nNgoai"/></td>
        </tr>
        <tr>  <td class="align-c">06</td>
            <td>(Lãi)/ lỗ do thanh lý TSCĐ</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct06_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct06_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct06_nNgoai"/></td>
        </tr>
        <tr>
<td class="align-c">07</td>
            <td>(Lãi)/ lỗ do bán, thanh lý bất động sản đầu tư</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct07_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct07_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct07_nNgoai"/></td>

        </tr>
        <tr><td class="align-c">08</td>
            <td>(Lãi)/ lỗ do thanh lý những khoản đầu tư, góp vốn dài hạn vào đơn vị khác, lãi, cổ tức nhận được, lợi nhuận được chia từ HĐ đầu tư, góp vốn dài hạn</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct08_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct08_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct08_nNgoai"/></td>
        </tr>
        <tr> <td class="align-c">09</td>
            <td>Chênh lệnh tỷ giá hối đoái chưa được thực hiện</td>
           
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct09_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct09_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct09_nNgoai"/></td>
        </tr>
        <tr> <td class="align-c">10</td>
            <td>Các điều chỉnh khác</td>
           
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct10_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct10_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct10_nNgoai"/></td>
        </tr>
             <tr>
            <td colspan="2"> <b><i>Những thay đổi về tài sản và công nợ hoạt động</i></b></td>
            <td/>
            <td/>
            <td/>
        </tr>
        <tr><td/>
            <td> <b><i>Những thay đổi về tài sản hoạt động</i></b></td>
            <td/>
            <td/>
            <td/>
        </tr>
        <tr><td class="align-c">11</td>
            <td>(Tăng)/ Giảm các khoản tiền gửi và cho vay các TCTD khác</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct11_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct11_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct11_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">12</td>
            <td>(Tăng)/ Giảm các khoản về kinh doanh chứng khoán</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct12_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct12_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct12_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">13</td>
            <td>(Tăng)/ Giảm các công cụ tài chính phái sinh và các tài sản tài chính khác</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct13_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct13_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct13_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">14</td>
            <td>(Tăng)/ Giảm các khoản cho vay khách hàng</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct14_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct14_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct14_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">15</td>
            <td>(Tăng)/ Giảm lãi, phí phải thu</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct15_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct15_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct15_nNgoai"/></td>
        </tr>
        <tr> <td class="align-c">16</td>
            <td>(Giảm)/ Tăng nguồn dự phòng để bù đắp tổn thất các khoản</td>
           
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct16_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct16_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct16_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">17</td>
            <td>(Tăng)/ Giảm khác về tài sản hoạt động</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct17_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct17_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct17_nNgoai"/></td>
        </tr>
        <tr>
            <td/>
            <td><b><i>Những thay đổi về công nợ hoạt động</i></b></td>
            <td/>
            <td/>
            <td/>
        </tr>
        <tr><td class="align-c">18</td>
            <td>Tăng/ (Giảm) các khoản nợ chính phủ và NHNN</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct18_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct18_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct18_nNgoai"/></td>
        </tr>
        <tr>  <td class="align-c">19</td>
            <td>Tăng/ (Giảm) các khoản tiền gửi, tiền vay các TCTD</td>
          
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct19_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct19_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct19_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">20</td>
            <td>Tăng/ (Giảm) tiền gửi của khách hàng (bao gồm cả Kho bạc Nhà nước)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct20_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct20_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct20_nNgoai"/></td>
        </tr>
        <tr> <td class="align-c">21</td>
            <td>Tăng/ (Giảm) các công cụ tài chính phái sinh và các khoản nợ tài chính khác</td>
           
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct21_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct21_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct21_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">22</td>
            <td>Tăng/ (Giảm) vốn tài trợ, uỷ thác đầu tư, cho vay mà TCTD phải chịu rủi ro</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct22_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct22_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct22_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">23</td>
            <td>Tăng/ (Giảm) phát hành giấy tờ có giá (ngoại trừ GTCG được tính vào hoạt động tài chính)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct23_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct23_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct23_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">24</td>
            <td>Tăng/ (Giảm) lãi, phí phải trả</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct24_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct24_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct24_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">25</td>
            <td>Tăng/(Giảm) khác về công nợ hoạt động</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct25_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct25_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct25_nNgoai"/></td>
        </tr>
        <tr>
            <b>
            <td colspan="2"><b>Lưu chuyển tiền thuần từ hoạt động kinh doanh trước thuế thu nhập (CT = 01 + 02 + …+ 25)</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/lcThuan_KD_tMinh"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNay/lcThuan_KD_nNay"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNgoai/lcThuan_KD_nNgoai"/></b></td></b>
        </tr>
        <tr><td class="align-c">26</td>
            <td>Thuế TNDN đã nộp (*)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct26_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct26_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct26_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">27</td>
            <td>Chi từ các quỹ của TCTD (*)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct27_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ct27_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ct27_nNgoai"/></td>
        </tr>
        <tr>
            <b><td class="align-c"><b>I</b></td>
            <td><b>Lưu chuyển tiền thuần từ hoạt động kinh doanh (I = 01 + 02 +…+ 27)</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ctI_tMinh"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNay/ctI_nNay"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNgoai/ctI_nNgoai"/></b></td>
            </b>
        </tr>
        
        <tr>

            <td colspan="2"><b>Lưu chuyển tiền từ hoạt động đầu tư</b> </td>
           <td/>
           <td/>
           <td/>

        </tr>
        <tr>  <td class="align-c">01</td>
            <td>Mua sắm tài sản cố định (*)</td>
          
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctII_1_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctII_1_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_1_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">02</td>
            <td>Tiền thu từ thanh lý, nhượng bán TSCĐ</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctII_2_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctII_2_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_2_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">03</td>
            <td>Tiền chi từ thanh lý, nhượng bán TSCĐ (*)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctII_3_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctII_3_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_3_nNgoai"/></td>
        </tr>
        <tr> <td class="align-c">04</td>
            <td>Mua sắm bất động sản đầu tư (*)</td>
           
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctII_4_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctII_4_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_4_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">05</td>
            <td>Tiền thu từ bán, thanh lý bất động sản đầu tư</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctII_5_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctII_5_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_5_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">06</td>
            <td>Tiền chi ra do bán, thanh lý bất động sản đầu tư (*)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctII_6_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctII_6_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_6_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">07</td>
            <td>Tiền chi đầu tư, góp vốn vào các đơn vị khác (Chi đầu tư mua công ty con, góp vốn liên doanh, liên kết, và các khoản đầu tư dài hạn khác) (*)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctII_7_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctII_7_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_7_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">08</td>
            <td>Tiền thu đầu tư, góp vốn vào các đơn vị khác (Thu bán, thanh lý công ty con, góp vốn liên doanh, liên kết, các khoản đầu tư dài hạn khác)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctII_8_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctII_8_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_8_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">09</td>
            <td>Tiền thu cổ tức và lợi nhuận được chia từ các khoản đầu tư, góp vốn dài hạn</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctII_9_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctII_9_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_9_nNgoai"/></td>
        </tr>
        <tr>
            <b> <td class="align-c"><b>II</b></td>
            <td><b>Lưu chuyển từ hoạt động đầu tư (II= 01 + 02 + ….+ 09)</b></td>
           
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ctII_tMinh"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNay/ctII_nNay"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNgoai/ctII_nNgoai"/></b></td>
            </b>
        </tr>
        <tr>

            <td colspan="2"><b>Lưu chuyển tiền từ hoạt động tài chính</b> </td>
           <td/>
           <td/>
           <td/>

        </tr>
        <tr><td class="align-c">01</td>
            <td>Tăng vốn cổ phần từ góp vốn và/hoặc phát hành cổ phiếu</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctIII_1_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctIII_1_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctIII_1_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">02</td>
            <td>Tiền thu từ phát hành giấy tờ có giá dài hạn có đủ điều kiện tính vào vốn tự có và các khoản vốn vay dài hạn khác</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctIII_2_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctIII_2_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctIII_2_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">03</td>
            <td>Tiền chi thanh toán giấy tờ có giá dài hạn có đủ điều kiện tính vào vốn tự có và các khoản vốn vay dài hạn khác (*)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctIII_3_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctIII_3_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctIII_3_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">04</td>
            <td>Cổ tức trả cho cổ đông, lợi nhuận đã chia (*)</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctIII_4_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctIII_4_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctIII_4_nNgoai"/></td>
        </tr>
        <tr> <td class="align-c">05</td>
            <td>Tiền chi ra mua cổ phiếu quỹ (*)</td>
           
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctIII_5_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctIII_5_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctIII_5_nNgoai"/></td>
        </tr>
        <tr><td class="align-c">06</td>
            <td>Tiền thu được do bán cổ phiếu quỹ</td>
            
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctIII_6_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctIII_6_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctIII_6_nNgoai"/></td>
        </tr>  
        <tr>
            <b><td class="align-c"><b>III</b></td>
            <td><b>Lưu chuyển tiền từ hoạt động tài chính (III= 01 + 02 +…+06)</b></td>
            
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ctIII_tMinh"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNay/ctIII_nNay"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNgoai/ctIII_nNgoai"/></b></td></b>
        </tr>
        <tr><b><td class="align-c"><b>IV</b></td>
            <td><b>Lưu chuyển tiền thuần trong kỳ (IV= I + II + III) </b></td>
            
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ctIV_tMinh"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNay/ctIV_nNay"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNgoai/ctIV_nNgoai"/></b></td></b>

        </tr>   
        <tr>
  <b> <td class="align-c">V</td>
            <td>Tiền và các khoản tương đương tiền tại thời điểm đầu kỳ</td>
          
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctV_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctV_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctV_nNgoai"/></td></b>
        </tr> 
        <tr>
      <b> <td class="align-c">VI</td>
            <td>Điều chỉnh ảnh hưởng của thay đổi tỷ giá</td>
     
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ctVI_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNay/ctVI_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/SoNamNgoai/ctVI_nNgoai"/></td></b>
        </tr>   
        <tr><b><td class="align-c"><b>VII</b></td>
            <td><b>Tiền và các khoản tương đương tiền tại thời điểm cuối kỳ (VII = IV + V + VI)</b></td>
            
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ctVII_tMinh"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNay/ctVII_nNay"/></b></td>
            <td class="number align-r"><b class="number"><xsl:value-of select="$pluc03/SoNamNgoai/ctVII_nNgoai"/></b></td>
             </b>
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