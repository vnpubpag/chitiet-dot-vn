<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeaderPL01_2_HKNN_TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
				
		<div class="header_div">
			<table>
				<!-- mới -->
				<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b>PHỤ LỤC</b><br/>
												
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
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
							<br/>
							<br/>
						</i>
					</td>
				</tr>
				
			</table>
					
			
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
        <xsl:variable name="ghiChuPL" select="'(Dành cho vận tải hàng không quốc tế)'"/>
		<xsl:variable name="ghiChuPL1" select="''"/>
		
	<!--start phu luc 01-2/HKNN - BẢNG KÊ THU NHẬP VẬN TẢI QUỐC TẾ -->
  <xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_01_2_HKNN">	
	<xsl:variable name="pluc01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_01_2_HKNN"/>	
	<xsl:call-template name="tkhaiHeaderPL01_2_HKNN_TT80">
		<xsl:with-param name="mauTKhai" select="'01-2/HKNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ THU NHẬP VẬN TẢI QUỐC TẾ'"/>
		<xsl:with-param name="ghiChuPL" select="'(Dành cho trường hợp hoán đổi/chia chỗ trong vận tải hàng không quốc tế)'"/>
			
	  </xsl:call-template>
	  
	<xsl:for-each select="$pluc01/NoiDungPL01_2_HKNN">
		<xsl:variable name="currentRowsParent" select="position()"/>
		<xsl:if test="$currentRowsParent &gt; 1 ">
		
		<br/>______________________________________________________________________________________________________________
		<br/>
		<xsl:call-template name="tkhaiHeaderPL01_2_HKNN_TT80">
		<xsl:with-param name="mauTKhai" select="'01-2/HKNN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ THU NHẬP VẬN TẢI QUỐC TẾ'"/>
		<xsl:with-param name="ghiChuPL" select="'(Dành cho trường hợp hoán đổi/chia chỗ trong vận tải hàng không quốc tế)'"/>
			
	  </xsl:call-template>
		</xsl:if>
		
			<table>
				<tr>
					<td class="align-l"><b>[01] Kỳ tính thuế:</b> Từ <xsl:value-of select="ihtkk:stringDatetime(ct01_tu,'dd/mm/yyyy')"/> đến <xsl:value-of select="ihtkk:stringDatetime(ct01_den,'dd/mm/yyyy')"/> 
					</td>
				</tr>
				
				<tr>
					<td class="align-l"><b>[02] Tên hãng vận tải nước ngoài: </b><xsl:value-of select="ct02"/>
					</td>
				</tr>
				<tr>
					<td class="align-l"><b>[03]</b> Nước cư trú: <xsl:value-of select="ct03_ten"/>
					</td>
				</tr>
				<tr>
					<td class="align-l" colspan="2"><b>[04]</b> Tên/hô hiệu phương tiện vận tải: <xsl:value-of select="ct04"/>
					</td>
				</tr>
				
				<tr>
					<td class="align-l" colspan="2"><b>[05] Tên văn phòng/ đại lý bán vé tại Việt Nam:</b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td class="align-l" colspan="2"><b>[06]</b> Mã số thuế nộp thay của Bên Việt Nam: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
				<tr>
					<td class="align-l" colspan="2"><b>[07] Tên Đại lý thuế (nếu có): </b><xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
					</td>
				</tr>
				<tr>
					<td class="align-l" colspan="2"><b>[08]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
					</td>
				</tr>
			</table>
			<div class="ndungtkhai_div">
				<div class="content">
					<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>

					<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>Kỳ vận chuyển</b></td>
							<td class="align-c"><b>Cảng đi</b></td>
							<td class="align-c"><b>Cảng đến</b></td>
							<td class="align-c"><b>Số chỗ hoán đổi/chia (theo thỏa thuận hoán đổi/chia chỗ)</b></td>
							<td class="align-c"><b>Số chỗ hoán đổi thực tế</b></td>
							<td class="align-c"><b>Doanh thu quy đổi</b></td>
							<td class="align-c"><b>Thuế thu nhập doanh nghiệp phải nộp</b></td>
							<td class="align-c"><b>Thuế thu nhập doanh nghiệp đề nghị miễn, giảm</b></td>
							
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
						</tr>
						
				        <xsl:for-each select="BKeTNhapVTaiQTe/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="ct1"/></td>
								<td class="align-c"><xsl:value-of select="ct2"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>								
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							    <td colspan="3" class="tkhaiheader"><b>Tổng cộng</b></td>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(BKeTNhapVTaiQTe/tongct4)"/></b></td>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(BKeTNhapVTaiQTe/tongct5)"/></b></td>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(BKeTNhapVTaiQTe/tongct6)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(BKeTNhapVTaiQTe/tongct7)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(BKeTNhapVTaiQTe/tongct8)"/></b></td>
						</tr>	  
					</table>	
				</div>
			</div>
	</xsl:for-each>
	<table style="page-break-inside: avoid;width:100%">
		<tr>
			<td>	
				<xsl:call-template name="tkhaiFooter"/>
					<div class="ghichu">	  
						<u><b>Ghi chú:</b></u><br/>
						- <i>Cột (1) đến (3) ghi hành trình vận chuyển tương ứng với số liệu doanh thu vận chuyển theo quý. Đối với trường hợp được tạm miễn thuế từ đầu năm là số liệu doanh thu vận chuyển của năm nhưng tập hợp theo từng quý trong năm.</i><br/>			
						- <i>Cột (4) ghi số chỗ được sử dụng miễn phí quy định trong thỏa thuận hoán đổi/chia chỗ.</i><br/>
						- <i>Cột (5) ghi số chỗ đã thực tế sử dụng trên máy bay của hãng đối tác.</i><br/>
						- <i>Cột (6) ghi doanh thu quy đổi đã là số tiền thu được từ khách hàng theo quý đối với số chỗ đã sử dụng thực tế không vượt quá hạn mức được sử dụng trên cơ sở thỏa thuận hoán đổi/chia chỗ. Đối với trường hợp được tạm miễn thuế từ đầu năm là số liệu doanh thu vận chuyển của năm nhưng tập hợp theo từng quý trong năm.</i><br/>
					</div>
					<div id="sigDiv"/>
			</td>
		</tr>
	</table>
</xsl:if>
	<!--end phu luc 01-2/HKNN-->
	
	
	</xsl:template>		
</xsl:stylesheet>