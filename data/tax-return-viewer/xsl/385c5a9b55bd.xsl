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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC  ngày 6/11/2013 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
			
		<!-- Phụ lục 01-1/GTGT -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL01_1_GTGT">	
		<xsl:variable name="pl01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL01_1_GTGT"/>
			<xsl:call-template name="tkhaiHeader-pluc">
		<xsl:with-param name="mauTKhai" select="'01-1/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ HOÁ ĐƠN, CHỨNG TỪ HÀNG HOÁ, DỊCH VỤ BÁN RA'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai thuế GTGT mẫu số 01/GTGT)'"/>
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
							 <td class="align-c" rowspan="2"><b>Doanh số bán chưa có thuế GTGT</b></td>
							 <td class="align-c" rowspan="2"><b>Thuế GTGT</b></td>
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
								<td class="align-c">(11)</td>
							</tr>
							<tr>
								<td colspan="11"><i>1. Hàng hóa, dịch vụ không chịu thuế giá trị gia tăng (GTGT):</i></td>
							</tr>
						   <xsl:for-each select="$pl01/HHDVKChiuThue/ChiTietHHDVKChiuThue/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh,'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGT)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng Cộng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/HHDVKChiuThue/tongDThuBRaKChiuThue)"/></b></td>
							  <td/>
							  <td/>
							</tr>   
							
							<tr>
								<td colspan="11"><i>2. Hàng hóa, dịch vụ chịu thuế suất thuế GTGT 0% (*):</i></td>
							</tr>
						   <xsl:for-each select="$pl01/HHDVThue0/ChiTietHHDVThue0/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
						     <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh,'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGT)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng Cộng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/HHDVThue0/tongDThuBRaThue0)"/></b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/HHDVThue0/tongThueBRaThue0)"/></b></td>
							  <td/>
							</tr>
							
							<tr>
								<td colspan="11"><i>3. Hàng hóa, dịch vụ chịu thuế suất thuế GTGT 5%:</i></td>
							</tr>
						   <xsl:for-each select="$pl01/HHDVThue5/ChiTietHHDVThue5/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh,'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGT)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng Cộng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/HHDVThue5/tongDThuBRaThue5)"/></b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/HHDVThue5/tongThueBRaThue5)"/></b></td>
							  <td/>
							</tr>
							
							<tr>
								<td colspan="11"><i>4. Hàng hóa, dịch vụ chịu thuế suất thuế GTGT 10%:</i></td>
							</tr>
						   <xsl:for-each select="$pl01/HHDVThue10/ChiTietHHDVThue10/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh,'dd/mm/yyyy')"/></td>							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGT)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng Cộng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/HHDVThue10/tongDThuBRaThue10)"/></b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/HHDVThue10/tongThueBRaThue10)"/></b></td>
							  <td/>
							</tr>
							
							<tr>
								<td colspan="11"><i>5. Hàng hóa, dịch vụ không phải tổng hợp trên tờ khai 01/GTGT:</i></td>
							</tr>
						   <xsl:for-each select="$pl01/HHDVBRaKhongTHop/ChiTietHHDVBRaKhongTHop/HDonBRa">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuMauHDon"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieuHDon"/></td>
							  <td class="align-c"><xsl:value-of select="soHDon"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayPHanh,'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="tenNMUA"/></td>
							  <td class="align-c"><xsl:value-of select="mstNMUA"/></td>
							  <td class="align-l"><xsl:value-of select="matHang"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(dsoBanChuaThue)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGT)"/></td>
							  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
							</xsl:for-each>
							<tr>
							  <td colspan="8" class="align-l"><b>Tổng Cộng</b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/HHDVBRaKhongTHop/tongDThuBRaKoKKhai)"/></b></td>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01/HHDVBRaKhongTHop/tongThueBRaKoKKhai)"/></b></td>
							  <td/>
							</tr>
						</table>  
<div class="ghichu">						
				<div><b>Tổng doanh thu hàng hóa, dịch vụ bán ra (**): <xsl:value-of select="ihtkk:formatNumber($pl01/tongDThuBRa)"/></b></div>
				<div><b>Tổng doanh thu hàng hoá, dịch vụ bán ra chịu thuế GTGT (***): <xsl:value-of select="ihtkk:formatNumber($pl01/tongDThuBRaChiuThue)"/></b></div>
				<div><b>Tổng thuế GTGT của hàng hóa, dịch vụ bán ra (****): <xsl:value-of select="ihtkk:formatNumber($pl01/tongThueBRa)"/></b></div>
			</div>
	</div>		
			</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  			
			<xsl:call-template name="tkhaiFooter"/>	
<div class="ghichu">
		<div><i><u><b>Ghi chú: </b></u></i></div><br/>
		<div><i>(*) Trường hợp phát sinh hàng hóa, dịch vụ chịu thuế suất thuế GTGT 0% thì lập gửi kèm theo Bảng kê hàng hóa, dich vụ được áp dụng thuế suất thuế GTGT 0%- mẫu số 01-3/GTGT</i></div>
		<div><i>(**) Tổng doanh thu hàng hóa, dịch vụ bán ra là tổng cộng số liệu tại cột 8 của dòng tổng của các chỉ tiêu 1, 2, 3, 4.</i></div>
		<div><i>(***) Tổng doanh thu hàng hóa, dịch vụ bán ra chịu thuế GTGT là tổng cộng số liệu tại cột 9 của  dòng tổng của các chỉ tiêu 2, 3, 4.</i></div>
		<div><i>(****) Tổng số thuế GTGT của hàng hóa, dịch vụ bán ra là tổng cộng số liệu tại cột 10 của  dòng tổng của các chỉ tiêu 2, 3, 4.</i></div>
</div>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
		<!-- Kết thúc PL 01-1/GTGT -->
		
		</xsl:template>		
</xsl:stylesheet>