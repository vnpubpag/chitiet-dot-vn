<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader_01TB_KTDL">
		<xsl:param name="mauTBao"/>
		<xsl:param name="soTBao"/>
		<xsl:param name="ngayTBao"/>
		<xsl:param name="motaTBao"/>
		<xsl:param name="moTaBieuMau"/>
		<table cellpadding="0" cellspacing="0" width="100%">
			<tbody>
				<tr>
					<td colspan="4" align="right">
						<div/>
						<div class="bieu_mau_div" style="width: 30%; float: right;">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTBao"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/> </span>
							</div>
							<br/>
						</div>
					</td>
				</tr>
				<tr>
					<td width="30%">
						<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
							<b>TỔNG CỤC THUẾ </b>
							<br/>
						 _______________<br/>
						</div>
						<div class="align-c">Số: <xsl:value-of select="$soTBao"/>
					</div>
					</td>
					<td width="70%">
						<div align="center" style="margin:0; padding:0;">
							<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b>
							<br/>
					_______________<br/>
							<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue/ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue/ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime(TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue/ngayTBao,'yyyy')"/>
							</i>
						</div>
					</td>
				</tr>
				<tr>
					<td colspan="2" align="center">
						<br/>
						<br/>
						<br/>
						<b>THÔNG BÁO</b>
						<br/>
							<b>Về việc kết quả kiểm tra dữ liệu hóa đơn diện tử</b>
						
					</td>
				</tr>
				<tr>
					<td colspan="3" align="center">
						<br/>

						<div> Kính gửi: <xsl:value-of select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue/tenNNhan"/></div>
						<div>                             <xsl:value-of select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue/maNNhan"/></div>
						
						<br/>
							 
						
					</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	
	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="NNhanTBaoThue" select="TTBaoThueDTu/TBaoThue/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:variable name="moTaBieuMau" select="''"/>
		<xsl:call-template name="tbaoHeader_01TB_KTDL">
			<xsl:with-param name="mauTBao" select="'01/TB-KTDL'"/>
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>
		</xsl:call-template>
		<br/>
		<div>            Căn cứ Thông điệp chuyển dữ liệu hóa đơn điện tử không mã đến CQT của người nộp thuế (NNT)/Tổ chức cung cấp dịch vụ hóa đơn điện tử gửi tới cơ quan thuế lúc
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/>
				giờ
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/>
				phút ngày
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
				tháng
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
				năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>, cơ quan thuế đã tiếp nhận gói dữ liệu hóa đơn điện tử:
			</div>
			<div>            Mã giao dịch điện tử: 
				<xsl:value-of select="$ndungTBao/maGiaoDichDTu"/>
			</div>
			<div>            Mã số thuế: 
				<xsl:value-of select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue/maNNhan"/>
			</div>
			<div>            Số lượng dữ liệu trong gói: 1
			</div>
			<div>            Cơ quan thuế thông báo kết quả kiểm tra sơ bộ tính hợp lệ của gói dữ liệu HDDT như sau: 
			</div>

			
		<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='Y'">
			<div>            Kết quả kiểm tra sơ bộ gói dữ liệu của NNT/Tổ chức cung cấp dịch vụ HDDT gửi đến cơ quan thuế là hợp lệ. 
			</div>
			<div>            Trong trường hợp cơ quan thuế kiểm tra và phát hiện dữ liệu chi tiết có sai sót, cơ quan thuế sẽ có thông báo đến người nộp thuế.
			</div>
		</xsl:if>
		<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='N'">

			<div>            Kết quả kiểm tra sơ bộ tính gói dữ liệu của người nộp thuế (NNT)/ Tổ chức cung cấp dịch vụ hóa đơn điện tử gửi tới cơ quan thuế là không hợp lệ.
			</div>
			<div>            Lý do:</div>
			<br/>
			<table class="tkhai_table">
				<tr>
					<td class="align-c">
						<b>STT</b>
					</td>
					<td class="align-l">
						<b>Mô tả lỗi</b>
					</td>
					<td class="align-l">
						<b>Hướng dẫn xử lý</b>
					</td>
					<td class="align-l">
						<b>Ghi chú</b>
					</td>
				</tr>
				<tr>
					<td class="align-c">(1)</td>
					<td class="align-c">(2)</td>
					<td class="align-c">(3)</td>
					<td class="align-c">(4)</td>
				</tr>
				<xsl:for-each select="TBaoThueDTu/TBaoThue/NDungTBao/LyDo/CTietLyDo">
					<xsl:variable name="currentRows" select="position()"/>
					<tr>
						<td class="align-c">
							<xsl:value-of select="$currentRows"/>
						</td>
						<td class="align-l">
							<xsl:value-of select="moTaLoi"/>
						</td>
						<td class="align-l">
							<xsl:value-of select="huongDanXuLy"/>
						</td>
						<td class="align-l">
							<xsl:value-of select="ghiChu"/>
						</td>
					</tr>
				</xsl:for-each>
			</table>
			<br/>
		</xsl:if>

		<div>            Trường hợp NNT/Quý đơn vị cần biết thêm thông tin chi tiết xin vui lòng truy cập đường dẫn <xsl:value-of select="TBaoThueDTu/TBaoThue/NDungTBao/duongDan"/> hoặc liên hệ với Cơ quan thuế để được hỗ trợ.</div>
		<div>            Cơ quan thuế thông báo để người nộp thuế biết và thực hiện./.</div>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>