<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="tenPL1"/>	
        <xsl:param name="ghiChuPL"/>
        
        <div class="header_div">			
            <table style="width:100%">
			
			<!-- mới -->
			<tr>
            <td class="align-c" style="width:80%">
                <b>PHỤ LỤC</b>
            </td>
            <td style="width:17% vertical-align: top;" rowSpan="5" align="top">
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
                <td class="bketitle">
					<b>
						<xsl:value-of select="$tenPL"/>
					</b>
                </td>
          </tr>
        <tr>
            <td class="bketitle">
                <b>
                    <xsl:value-of select="$tenPL1"/>
                </b>
            </td>
        </tr>
        <tr>
            <td class="align-c">
                <i>
                    <xsl:value-of select="$ghiChuPL"/>
                </i>
            </td>
        </tr>
			<!-- end -->
                <tr>
                    <td class="align-c" colspan="2">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[02] Tên người nộp thuế: </b> 
                        <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td><!--style:height="25"-->
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[03]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                <xsl:if test="$ttkthue/DLyThue">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="not($ttkthue/DLyThue)">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: </td>
                    </tr>
                </xsl:if>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="' '"/>
			 
	<!-- Phụ lục 04-1/GTGT -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL04_1_GTGT">	
		<xsl:variable name="pl04" select="HSoThueDTu/HSoKhaiThue/PLuc/PL04_1_GTGT"/>
			<xsl:call-template name="tkhaiHeader-pluc">
		<xsl:with-param name="mauTKhai" select="'04-1/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ HOÁ ĐƠN, CHỨNG TỪ HÀNG HOÁ, DỊCH VỤ BÁN RA'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai thuế GTGT mẫu số 04/GTGT)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
					<div class="donvitien"><i>Đơn vị tiền: đồng Việt Nam</i></div>
						<table class="tkhai_table">
							<tr>
							 <td class="align-c" rowspan="2"><b>STT</b></td>
							 <td class="align-c" colspan="4"><b>Hoá đơn, chứng từ bán ra</b></td>
							 <td class="align-c" rowspan="2"><b>Tên người mua</b></td>
							 <td class="align-c" rowspan="2"><b>Mã số thuế người mua</b></td>
							 <td class="align-c" rowspan="2"><b>Mặt hàng</b></td>
							 <td class="align-c" rowspan="2"><b>Doanh số bán</b></td>
							 <td class="align-c" rowspan="2"><b>Ghi chú</b></td>
							</tr>
							<tr>
							 <td class="align-c"><b>Ký hiệu mẫu hoá đơn</b></td>
							 <td class="align-c"><b>Ký hiệu hóa đơn</b></td>
							 <td class="align-c"><b>Số hoá đơn</b></td>
							 <td class="align-c"><b>Ngày, tháng, năm phát hành</b></td>
							</tr>
							<tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
								<td class="align-c">(7)</td>
								<td class="align-c">(8)</td>
								<td class="align-c">(9)</td>
								<td class="align-c">(10)</td>
							</tr>
							<tr>
								<td colspan="10"><i>1. Hàng hóa, dịch vụ không chịu thuế GTGT hoặc hàng hoá, dịch vụ áp dụng thuế suất 0%:</i></td>
							</tr>
						   <xsl:for-each select="$pl04/HHDVKChiuThue/ChiTietHHDVKChiuThue/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
							    <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh, 'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl04/HHDVKChiuThue/tongDoanhSoBan_1          )"/></b></td>
							  <td/>
							  <td/>
							</tr>   
							
							<tr>
								<td colspan="10"><i>2.  Phân phối, cung cấp hàng hóa áp dụng thuế suất  1%:</i></td>
							</tr>
						   <xsl:for-each select="$pl04/HHDVThue1/ChiTietHHDVThue1/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
							   <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh, 'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl04/HHDVThue1/tongDoanhSoBan_2)"/></b></td>
								  <td/>
							</tr>
							<tr>
								<td colspan="10"><i>3. Dịch vụ, xây dựng không bao thầu nguyên vật liệu áp dụng thuế suất 5%:</i></td>
							</tr>
						   <xsl:for-each select="$pl04/HHDVThue5/ChiTietHHDVThue5/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
							    <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh, 'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl04/HHDVThue5/tongDoanhSoBan_3)"/></b></td>
							  <td/>
							</tr>
							<tr>
								<td colspan="10"><i>4. Sản xuất, vận tải, dịch vụ có gắn với hàng hóa, xây dựng có bao thầu nguyên vật liệu áp dụng thuế suất 3%:</i></td>
							</tr>
						   <xsl:for-each select="$pl04/HHDVThue3/ChiTietHHDVThue3/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
							    <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh, 'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl04/HHDVThue3/tongDoanhSoBan_4)"/></b></td>
							  <td/>
							</tr>
							<tr>
								<td colspan="10"><i>5. Hoạt động kinh doanh khác áp dụng thuế suất  2%:</i></td>
							</tr>
						   <xsl:for-each select="$pl04/HHDVThue2/ChiTietHHDVThue2/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
							    <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh, 'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl04/HHDVThue2/tongDoanhSoBan_5)"/></b></td>
							  <td/>
							</tr>
						</table>  
<div class="ghichu">							
				<div><b>Tổng doanh thu hàng hóa, dịch vụ bán ra (*):  <xsl:value-of select="ihtkk:formatNumber($pl04/tongDThuBRa)"/></b></div>
				<div><b>Tổng doanh thu hàng hóa, dịch vụ không chịu thuế GTGT (**):  <xsl:value-of select="ihtkk:formatNumber($pl04/tongDThuBRaChiuThue)"/></b></div>
				<div><b>Tổng doanh thu hàng hóa, dịch vụ bán áp dụng tỷ lệ thuế/doanh thu (***):  <xsl:value-of select="ihtkk:formatNumber($pl04/tongThueBRa)"/></b></div>
</div>				
			</div>
			</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  			
			<xsl:call-template name="tkhaiFooter"/>
			<div><i><u><b>Ghi chú: </b></u></i></div><br/>
		<div><i>(*) Tổng doanh thu hàng hóa, dịch vụ bán ra là tổng cộng số liệu tại cột 9 của dòng tổng của các chỉ tiêu 1, 2, 3, 4, 5.</i></div>
		<div><i>(**) Tổng doanh thu hàng hóa, dịch vụ không chịu thuế GTGT là tổng cộng số liệu tại cột 9 của dòng tổng của chỉ tiêu 1</i></div>
		<div><i>(***)Tổng doanh thu hàng hóa, dịch vụ bán áp dụng tỷ lệ thuế/doanh thu là tổng cộng số liệu tại cột 9 của dòng tổng của của các chỉ tiêu  2, 3, 4, 5</i></div>
<div id="sigDiv"/>
</td>
</tr>
</table>		
		</xsl:if>
		
		<!-- Kết thúc PL 04-1/GTGT -->
		
	</xsl:template>		
</xsl:stylesheet>