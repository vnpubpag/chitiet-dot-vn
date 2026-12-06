<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC99_KQHDKD_DD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				
				<table class="ttinnnt_table">
					<tr>
						<td class="align-l" rowSpan="2">
							<p><b>Đơn vị báo cáo: </b> <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></p>
							<p><b>Địa chỉ: </b> <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
						</td>
						<tr>
							<td style="width:30%;text-align:center">
								<b>Mẫu số B02a - DN</b>
								<br/><i>(Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính)</i>
							</td>
						</tr>
					
					</tr>
					<tr>
						<td class="align-c" colspan="2">
							<br/>	
							<b>BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH GIỮA NIÊN ĐỘ<br/>(Dạng đầy đủ)</b>
						</td>
					</tr>
					<tr>
						<td class="align-c" colspan="2">
							<b/> Kỳ kế toán từ ngày <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/> 
							 đến ngày <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>)
						</td>
					</tr>
				</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC99_GND">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
			<table width="100%">
				<td class="align-c" width="30%">								
                                    <b>Người lập</b><br/>(Ký, họ tên) 
									<br/><xsl:value-of select="$tkchinh/PhanKy/nguoiLapBieu"/>
									<br/>
				</td>       
				<td class="align-c" width="30%">								
                                    <b>Kế toán trưởng </b><br/>(Ký,  họ tên) 
									<br/><xsl:value-of select="$tkchinh/PhanKy/keToanTruong"/>
									<br/>
				</td>       
				<td class="align-c" width="40%">								
                                    <i>Phê duyệt ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'dd')"/> 
									tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'mm')"/> 
									năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b><br/><i>(Ký, họ tên, đóng dấu) </i>
									<br/><xsl:value-of select="$tkchinh/PhanKy/NguoiDaiDien"/>
									<br/>
				</td>
			</table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL1" select="''"/>
		
		
<!-- KẾT QUẢ HOẠT ĐỘNG SẢN XUẤT KINH DOANH  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_KQHDSXKD">	
	<xsl:variable name="pluc01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_KQHDSXKD"/>	
	
		<xsl:call-template name="tkhaiHeader-plucBCTC99_KQHDKD_DD">
		<xsl:with-param name="mauTKhai" select="'Mẫu số B02a - DN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH GIỮA NIÊN ĐỘ'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL1"/>
	  </xsl:call-template>
	  
	<div class="ndungtkhai_div">
	<div class="content">
<!--    <div class="align-c"><b>BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH </b></div>	<br/>
    <div class="align-c"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></div>	<br/> -->
<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c" rowspan="2"><b>Chỉ tiêu </b></td>
            <td class="align-c" rowspan="2"><b>Mã số</b></td>
            <td class="align-c" rowspan="2"><b>Thuyết minh</b></td>
            <td class="align-c" colspan="2"><b>Quý <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhai"/></b></td>
            <td class="align-c" colspan="2"><b>Lũy kế từ đầu năm đến cuối quý này</b></td>
        </tr>
       <tr>
            <td class="align-c"><b>Năm nay</b></td>
            <td class="align-c"><b>Năm trước</b></td>
            <td class="align-c"><b>Năm nay</b></td>
            <td class="align-c"><b>Năm trước</b></td>
        </tr> 
        <tr>
            <td class="align-c">1</td>
            <td class="align-c">2</td>
            <td class="align-c">3</td>
            <td class="align-c">4 </td>
            <td class="align-c">5 </td>
            <td class="align-c">6 </td>
            <td class="align-c">7 </td>
        </tr>
       
        <tr>
            <td>1. Doanh thu bán hàng và cung cấp dịch vụ</td>
            <td class="align-c"><b>01</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct01"/></td>
        </tr>
        <tr>
            <td>2. Các khoản giảm trừ doanh thu</td>
            <td class="align-c">02</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct02"/></td>
        </tr>
		<tr>
            <td>3. Doanh thu thuần về bán hàng và cung cấp dịch vụ (10 = 01 - 02)</td>
            <td class="align-c">10</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct10"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct10"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct10"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct10"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct10"/></td>
        </tr>
		
        <tr>
            <td>4. Giá vốn hàng bán</td>
            <td class="align-c">11</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct11"/></td>
        </tr>
		
		<tr>
            <td>5. Lợi nhuận gộp về bán hàng và cung cấp dịch vụ (20 = 10-11)</td>
            <td class="align-c">20</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct20"/></td>
        </tr>
      
        <tr>
            <td>6. Lãi/lỗ của hoạt động bán, thanh lý bất động sản đầu tư</td>
            <td class="align-c">21</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct21"/></td>
        </tr>
        <tr>
            <td>7. Doanh thu hoạt động tài chính</td>
            <td class="align-c">22</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct22"/></td>
        </tr>
        <tr>
            <td>8. Chi phí tài chính</td>
            <td class="align-c">23</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct23"/></td>
        </tr>
        <tr>
            <td>- Trong đó: Chi phí đi vay</td>
            <td class="align-c">24</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct24"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct24"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct24"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct24"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct24"/></td>
        </tr>
        <tr>
            <td>9. Chi phí bán hàng</td>
            <td class="align-c">25</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct25"/></td>
        </tr>
		<tr>
            <td>10. Chi phí quản lý doanh nghiệp</td>
            <td class="align-c">26</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct26"/></td>
        </tr>
       <tr>
            <td>11. Lợi nhuận thuần từ hoạt động kinh doanh {30 = 20 +21 + 22 - (23 + 25 + 26)}</td>
            <td class="align-c">30</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct30"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct30"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct30"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct30"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct30"/></td>
        </tr>
       <tr>
            <td>12. Thu nhập khác</td>
            <td class="align-c">31</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct31"/></td>
        </tr>
		<tr>
            <td>13. Chi phí khác</td>
            <td class="align-c">32</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct32"/></td>
        </tr>
		<tr>
            <td>14. Lợi nhuận khác (40 = 31 - 32)</td>
            <td class="align-c">40</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct40"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct40"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct40"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct40"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct40"/></td>
        </tr>
		<tr>
            <td>15. Tổng lợi nhuận kế toán trước thuế (50 = 30 + 40)</td>
            <td class="align-c">50</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct50"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct50"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct50"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct50"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct50"/></td>
        </tr>
		<tr>
            <td>16. Chi phí thuế TNDN hiện hành</td>
            <td class="align-c">51</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct51"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct51"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct51"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct51"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct51"/></td>
        </tr>
		<tr>
            <td>17. Chi phí thuế TNDN hoãn lại</td>
            <td class="align-c">52</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct52"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct52"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct52"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct52"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct52"/></td>
        </tr>
		<tr>
            <td>18. Lợi nhuận sau thuế thu nhập doanh nghiệp (60 = 50 - 51 - 52)</td>
            <td class="align-c">60</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct60"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct60"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct60"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct60"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct60"/></td>
        </tr>
		<tr>
            <td>19. Lãi cơ bản trên cổ phiếu (*)</td>
            <td class="align-c">70</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct70"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/ct70"/></td>
        </tr>
		<tr>
            <td>20. Lãi suy giảm trên cổ phiếu (*)</td>
            <td class="align-c">71</td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct71"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct71"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct71"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamNay/ct71"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/LuyKeNamTruoc/c71"/></td>&gt;
        </tr>
 </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<xsl:call-template name="tkhaiFooter-BCTC99_GND">   
</xsl:call-template>
</tr>
</table>
</xsl:if>
</xsl:template>		
</xsl:stylesheet>