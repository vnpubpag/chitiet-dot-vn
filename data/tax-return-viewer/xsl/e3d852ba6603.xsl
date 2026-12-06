<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbao_01_1TB_HDT">	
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
                        <span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/>
                            </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
					BỘ TÀI CHÍNH  <br/>
						TỔNG CỤC THUẾ <br/>
						 ------------------<br/>
						 Số: <xsl:value-of select="$soTBao"/> /TB-HĐT
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập-Tự do-Hạnh phúc<br/>
	
					----------oOo-----------<br/>
					<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/>
					<b>THÔNG BÁO</b><br/>
					<b><xsl:value-of select="$motaTBao"/></b>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 110/2015/TT-BTC - dành riêng cho dịch vụ hoàn thuế điện tử)'"/>


		<xsl:call-template name="tbao_01_1TB_HDT">
			<xsl:with-param name="mauTBao" select="'01-2/TB-HĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>

		</xsl:call-template>
		<br/>
		
	<div>                      Kính gửi: <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/></div>
	<div>                      Mã số thuế: <xsl:value-of select="$NNhanTBaoThue/maNNhan"/></div> <br/>

						<div>          Căn cứ hồ sơ hoàn thuế điện tử của người nộp thuế gửi tới cơ quan thuế lúc <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/> phút <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'ii')"/> giây ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>, cơ quan Thuế xác nhận việc nộp hồ sơ hoàn thuế điện tử của người nộp thuế, cụ thể như sau:</div><br/>
						<div>          + Hồ sơ hoàn thuế điện tử: </div><br/>
						<table class="tkhai_table">
				<tr>
					<td rowspan="2" class="align-c"><b>STT</b></td>
					<td rowspan="2" class="align-c"><b>Tên hồ sơ hoàn thuế điện tử</b></td>
					<td colspan="2" class="align-c"><b>Kỳ hoàn thuế</b></td>
					<td rowspan="2" class="align-c"><b>Cơ quan thuế xử lý hồ sơ</b></td>
				</tr>
				<tr>
					<td class="align-c"><b>Từ kỳ</b></td>
					<td class="align-c"><b>Đến kỳ</b></td>
				</tr>
				<tr>
					<td class="align-c">(1)</td>
					<td class="align-c">(2)</td>
					<td class="align-c">(3)</td>
				   <td class="align-c">(4)</td>
				   <td class="align-c">(5)</td>
				</tr>
				
				 <xsl:for-each select="$ndungTBao/HoSoHoanThue/CTietHoSoThue">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="tenHSoDNHoan"/></td>
							  <td class="align-c"><xsl:value-of select="tuKyDNH"/></td>
							  <td class="align-c"><xsl:value-of select="denKyDNH"/></td>
							  <td class="align-l"><xsl:value-of select="tenNoiNop"/></td>
							</tr>
							</xsl:for-each>
			</table>	<br/>	
			
						<div>          + Mã giao dịch điện tử: <xsl:value-of select="$ndungTBao/maGiaoDichDTu"/></div> 
						<div>          + Trạng thái xử lý hồ sơ: Hồ sơ đề nghị hoàn thuế điện tử của người nộp thuế đã được nhận thành công vào ứng dụng quản lý thuế tập trung của ngành Thuế.</div>
						<div>          + Thời gian hẹn trả kết quả giải quyết: sau 06 (sáu) ngày làm việc kể từ ngày nhận đủ hồ sơ là ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/thoiGianHenTraKQ,'dd/mm/yyyy')"/>.</div> 
	<div>          Trường hợp hồ sơ diện kiểm tra trước, hoàn thuế sau hoặc cần giải trình, bổ sung thông tin, tài liệu, cơ quan Thuế sẽ có thông báo gửi người nộp thuế. </div> 
	<div>          Người nộp thuế cần biết thêm chi tiết, xin vui lòng liên hệ với cơ quan Thuế giải quyết hồ sơ hoàn thuế để được hỗ trợ trực tiếp.  </div>
<div>          Cơ quan Thuế thông báo để người nộp thuế biết, thực hiện./.</div>		
<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>	
	</xsl:template>		
</xsl:stylesheet>