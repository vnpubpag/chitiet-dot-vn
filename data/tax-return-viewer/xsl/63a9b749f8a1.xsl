<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_01_TDT">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td colspan="2" align="right">
					<div/>
					<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
							 <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>
                           ) </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>TỔNG CỤC THUẾ </b><br/>
						 _______________<br/></div>
						 <div class="align-c">Số: <xsl:value-of select="$soTBao"/>/TB-TĐT
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue/ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue/ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue/ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='Y'"> 	<b>V/v: Chấp nhận việc nộp hồ sơ khai thuế điện tử</b>
						</xsl:if>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='N'"> 	<b>V/v: Không chấp nhận việc nộp hồ sơ khai thuế điện tử</b>
						</xsl:if>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 110/2015/TT-BTC ngày 28/7/2015 của Bộ Tài chính'"/>

		<xsl:call-template name="tbaoHeader_01_TDT">
			<xsl:with-param name="mauTBao" select="'01/TB-TĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>

		</xsl:call-template>
		<br/>
		
	<div>                      Kính gửi: <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/></div>
	<div>                      Mã số thuế: <xsl:value-of select="$NNhanTBaoThue/maNNhan"/></div> <br/>
	
					<xsl:choose>
					<xsl:when test="$ndungTBao/lyDo!=''">
						<div>          Căn cứ chứng từ nộp thuế điện tử của người nộp thuế gửi tới cơ quan thuế lúc <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/> phút <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'ii')"/> giây, ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>. Cơ quan thuế thông báo về việc không nhận chứng từ nộp thuế điện tử của người nộp thuế, cụ thể như sau:</div><br/>
						<div>          + Tên chứng từ nộp thuế điện tử: </div><br/>
							<table class="tkhai_table">
				<tr>
					<td class="align-c"><b>STT</b></td>
					<td class="align-c"><b>Số GNT</b></td>
					<td class="align-c"><b>MST thụ hưởng</b></td>
					<td class="align-c"><b>Tên người thụ hưởng</b></td>
					<td class="align-c"><b>Tài khoản trích nợ</b></td>
					<td class="align-c"><b>Nộp cho KBNN</b></td>
					<td class="align-c"><b>Ngày nộp GNT</b></td>
					<td class="align-c"><b>Tổng số tiền nộp NSNN</b></td>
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
				</tr>
				
				 <xsl:for-each select="$ndungTBao/GiayNopTien/CTietGNT">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="soGNT"/></td>
							  <td class="align-c"><xsl:value-of select="mstThuHuong"/></td>
							  <td class="align-l"><xsl:value-of select="tenNTH"/></td>
							  <td class="align-l"><xsl:value-of select="taiKhoanTN"/></td>
							   <td class="align-l"><xsl:value-of select="tenKBNN"/></td>
							   <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayNopGNT, 'dd/mm/yyyy')"/></td>
							   <td class="align-r"><xsl:value-of select="tongTienNSNN"/></td> 
							</tr>
							
							</xsl:for-each>
			</table>	<br/>	
			
						<div>          + Lý do: <xsl:value-of select="$ndungTBao/lyDo"/></div> <br/>
					</xsl:when>
					<xsl:otherwise>
						<div>          Căn cứ chứng từ nộp thuế điện tử của người nộp thuế gửi tới cơ quan thuế lúc <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/> phút <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'ii')"/> giây, ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>. Cơ quan thuế xác nhận việc nộp chứng từ nộp thuế điện tử của người nộp thuế cụ thể như sau:</div> <br/>
						
						<div>          + Tên chứng từ nộp thuế điện tử: </div><br/>
						
			<table class="tkhai_table">
				<tr>
					<td class="align-c"><b>STT</b></td>
					<td class="align-c"><b>Số GNT</b></td>
					<td class="align-c"><b>MST thụ hưởng</b></td>
					<td class="align-c"><b>Tên người thụ hưởng</b></td>
					<td class="align-c"><b>Tài khoản trích nợ</b></td>
					<td class="align-c"><b>Nộp cho KBNN</b></td>
					<td class="align-c"><b>Ngày nộp GNT</b></td>
					<td class="align-c"><b>Tổng số tiền nộp NSNN</b></td>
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
				</tr>
				
				 <xsl:for-each select="$ndungTBao/GiayNopTien/CTietGNT">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="soGNT"/></td>
							  <td class="align-c"><xsl:value-of select="mstThuHuong"/></td>
							  <td class="align-l"><xsl:value-of select="tenNTH"/></td>
							  <td class="align-l"><xsl:value-of select="taiKhoanTN"/></td>
							   <td class="align-l"><xsl:value-of select="tenKBNN"/></td>
							   <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayNopGNT, 'dd/mm/yyyy')"/></td>
							   <td class="align-r"><xsl:value-of select="tongTienNSNN"/></td> 
							</tr>
							
							</xsl:for-each>
			</table>	<br/>	
			
						 
						<div>          + Mã giao dịch điện tử: <xsl:value-of select="$ndungTBao/maGiaoDichDTu"/></div> <br/>
					</xsl:otherwise>
				</xsl:choose>
						
	
	<div>          Người nộp thuế cần biết thêm chi tiết xin vui lòng truy cập theo đường dẫn: <xsl:value-of select="$ndungTBao/duongDan"/> hoặc gọi điện tới số hotline: <xsl:value-of select="$ndungTBao/hotline"/> để được hỗ trợ trực tiếp.</div> <br/>
	
<div>          Cơ quan thuế thông báo để người nộp thuế biết, thực hiện./.</div>	
<div>          Mã hồ sơ tra cứu trên Cổng dịch vụ công quốc gia: <xsl:value-of select="$ndungTBao/maHoSoDvc"/></div>	
<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>		
	</xsl:template>		
</xsl:stylesheet>