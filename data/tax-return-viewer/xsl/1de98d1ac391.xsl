<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader_01_2TDT_19_BKNT_TMDT">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
		<!--	<tr>
				<td   colspan="4"  align="right" >
					<div data-ix-endtag="1"/>
					<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div >Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
							 <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>) </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>-->
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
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
					<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='Y' or TBaoThueDTu/TBaoThue/NDungTBao/trangThai='Y1'"> <b>Về việc chấp nhận Bảng kê chi tiết số tiền nộp thuế của tổ chức quản lý </b>
					<br/>
					<b>nền tảng thương mại điện tử</b>
						</xsl:if>
					<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='N'"> <b>Về việc không chấp nhận Bảng kê chi tiết số tiền nộp thuế của tổ chức quản lý </b>
					<br/>
					<b>nền tảng thương mại điện tử</b>
						</xsl:if>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
	
	
	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="NNhanTBaoThue" select="TTBaoThueDTu/TBaoThue/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 19/2021/TT-BTC ngày 18/3/2021 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:call-template name="tbaoHeader_01_2TDT_19_BKNT_TMDT">
			<xsl:with-param name="mauTBao" select="'01-02/TB-TĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>
		</xsl:call-template>
		<br/>
		<div>                      Căn cứ quy định tại Luật Quản lý thuế ngày 13/6/2019;</div>
		<div>                      Căn cứ quy định tại Thông tư số 19/2021/TT- BTC ngày 18/3/2021 của Bộ trưởng Bộ Tài chính hướng dẫn giao dịch điện tử trong lĩnh vực thuế.</div>
		<br/>
		<xsl:if test="$ndungTBao/trangThai='N'">
			<div>          Căn cứ Bảng kê chi tiết số tiền nộp thuế của tổ chức quản lý nền tảng thương mại điện tử do  <xsl:value-of select="$ndungTBao/tenNNT"/> (MST: <xsl:value-of select="$ndungTBao/mst"/>)
				<i> gửi tới cơ quan thuế </i>
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/>
				giờ
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/>
				phút ngày
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
				tháng
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
				năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>, mã giao dịch điện tử:
				<xsl:value-of select="$ndungTBao/maGiaoDichDTu"/>. Cơ quan thuế thông báo về việc không chấp nhận Bảng kê chi tiết số tiền nộp thuế của tổ chức quản lý nền tảng thương mại điện tử của
				<xsl:value-of select="$ndungTBao/tenNNT"/>
				<i> gửi tới cơ quan thuế</i>, cụ thể như sau:
			</div>
			<br/>
			<div>           - Ngày gửi:
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayGui, 'dd/mm/yyyy')"/>
			</div>
			<br/>
			<!--<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; - Kỳ gửi:
				<xsl:value-of select="$ndungTBao/kyGui"/>
			</div>-->
			<br/>
			<div>           - Lần gửi:
				<xsl:value-of select="$ndungTBao/lanGui"/>
			</div>
			<br/>
			<div>           - Mã giao dịch điện tử:
				<xsl:value-of select="$ndungTBao/maGiaoDichDTu"/>
			</div>
			<br/>
			<div>          - Lý do không chấp nhận cụ thể như sau:</div>
			<br/>
			<table class="tkhai_table">
				<tr>
					<td class="align-c">
						<b>STT</b>
					</td>
					<td class="align-l">
						<b>Thông tin có sai sót</b>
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
				<xsl:for-each select="$ndungTBao/LyDo/CTietLyDo">
					<xsl:variable name="currentRows" select="position()"/>
					<tr>
						<td class="align-c">
							<xsl:value-of select="$currentRows"/>
						</td>
						<td class="align-l">
							<!--<xsl:value-of select="tenNhomLoi"/>-->
							<xsl:value-of select="tenLoi"/>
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
			<div>           Đề nghị <xsl:value-of select="$ndungTBao/tenNNT"/> điều chỉnh và gửi lại Bảng kê chi tiết số tiền nộp thuế của tổ chức quản lý nền tảng thương mại điện tử  theo hướng dẫn nêu trên.
</div>
		</xsl:if>
		<xsl:if test="$ndungTBao/trangThai='Y'and $ndungTBao/DulieuPsinhLoi/CTietDuLieuPSinh/dLieuLoi = ''">
			<div>          Căn cứ Bảng kê chi tiết số tiền nộp thuế của tổ chức quản lý nền tảng thương mại điện tử do
				<xsl:value-of select="$ndungTBao/tenNNT"/>
				(MST: <xsl:value-of select="$ndungTBao/mst"/>)
				<i> gửi tới cơ quan thuế </i>
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/>
				giờ
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/>
				phút ngày
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
				tháng
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
				năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>, mã giao dịch điện tử:
				<xsl:value-of select="$ndungTBao/maGiaoDichDTu"/>. Cơ quan thuế thông báo về việc chấp nhậnBảng kê chi tiết số tiền nộp thuế của tổ chức quản lý nền tảng thương mại điện tử của
				<xsl:value-of select="$ndungTBao/tenNNT"/>
				<i> gửi tới cơ quan thuế</i>, cụ thể như sau:
			</div>
			<div>           - Ngày gửi:
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayGui, 'dd/mm/yyyy')"/>
			</div>
			<!--<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; - Kỳ gửi:
				<xsl:value-of select="$ndungTBao/kyGui"/>
			</div>-->
			<div>           - Lần gửi:
				<xsl:value-of select="$ndungTBao/lanGui"/>
			</div>
			<br/>
			<div>           - Mã giao dịch điện tử:
				<xsl:value-of select="$ndungTBao/maGiaoDichDTu"/>
			</div>
			<br/>
			<div>           “Bảng kê chi tiết số tiền nộp thuế của tổ chức quản lý nền tảng thương mại điện tử” do người nộp thuế gửi được cơ quan thuế chấp nhận vào lúc
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/>
				giờ
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/>
				phút ngày
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
				tháng
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
				năm
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>.
			</div>
			<br/>
			<div>           Cơ quan thuế sẽ thực hiện trả kết quả chấp nhận “Bảng kê chi tiết số tiền nộp thuế của tổ chức quản lý nền tảng thương mại điện tử ” cho người nộp thuế qua Cổng thông tin điện tử của CỤC THUẾ.</div>
			<br/>
		</xsl:if>
		<!--<xsl:if test="$ndungTBao/trangThai='Y' and $ndungTBao/DulieuPsinhLoi/CTietDuLieuPSinh/dLieuLoi != ''">
		<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;Căn cứ Danh sách số hiệu tài khoản thanh toán của người nộp thuế do
				<xsl:value-of select="$ndungTBao/tenNHTM"/>
				(MST: <xsl:value-of select="$ndungTBao/mst"/>)
				<i> gửi tới cơ quan thuế </i>
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/>
				giờ
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/>
				phút ngày
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
				tháng
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
				năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>, mã giao dịch điện tử:
				<xsl:value-of select="$ndungTBao/maGiaoDichDTu"/>. Cơ quan thuế thông báo về việc chấp nhận Danh sách số hiệu tài khoản thanh toán của người nộp thuế của
				<xsl:value-of select="$ndungTBao/tenNHTM"/>
				<i> gửi tới cơ quan thuế</i>, cụ thể như sau:
			</div>
			<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; - Ngày gửi:
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayGui, 'dd/mm/yyyy')"/>
			</div>
			<br/>
			<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; - Kỳ gửi:
				<xsl:value-of select="$ndungTBao/kyGui"/>
			</div>
			<br/>
			<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; - Lần gửi:
				<xsl:value-of select="$ndungTBao/lanGui"/>
			</div>
			<br/>
			<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; - Mã giao dịch điện tử:
				<xsl:value-of select="$ndungTBao/maGiaoDichDTu"/>
			</div>
			<br/>
			<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; “Danh sách số hiệu tài khoản thanh toán của người nộp thuế” do ngân hàng gửi được cơ quan thuế chấp nhận vào lúc
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'hh')"/>
				giờ
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mi')"/>
				phút ngày
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'dd')"/>
				tháng
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'mm')"/>
				năm
				<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoSo,'yyyy')"/>.
			</div>
			<br/>
			<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;
				<i>Tuy nhiên, qua rà soát dữ liệu cung cấp, cơ quan thuế phát hiện một số dòng dữ liệu chi tiết NHTM cung cấp phát sinh lỗi cụ thể:</i>
			</div>
			<br/>
			<table class="tkhai_table">
		
				<tr>
					<td class="align-c">
						<b>STT</b>
					</td>
					<td class="align-c">
						<b>Dữ liệu có sai sót</b>
					</td>
					<td class="align-c">
						<b>Tên lỗi</b>
					</td>
					<td class="align-c">
						<b>Hướng dẫn xử lý</b>
					</td>
				</tr>
				<tr>
					<td class="align-c">(1)</td>
					<td class="align-c">(2)</td>
					<td class="align-c">(3)</td>
					<td class="align-c">(4)</td>
				</tr>
					<xsl:for-each select="$ndungTBao/DulieuPsinhLoi/CTietDuLieuPSinh">
						<xsl:variable name="currentRows" select='position()'/>
					<tr>
						<td class="align-c">
							<xsl:value-of select="$currentRows"/>
						</td>
						<td class="align-c">
							<xsl:value-of select="dLieuLoi"/>
						</td>
						<td class="align-l">
							<xsl:value-of select="tenLoi"/>
						</td>
						<td class="align-l">
							<xsl:value-of select="huongDanXuLy"/>
						</td>
					</tr>
						</xsl:for-each>
					
			</table>
			<br/>
			<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;
				<i>Đề nghị ngân hàng rà soát thông tin cung cấp và gửi lại vào kỳ cung cấp dữ liệu tiếp theo.</i>
			</div>
			<br/>
			<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; Trường hợp cần giải trình, bổ sung thông tin, tài liệu, cơ quan thuế sẽ có thông báo gửi ngân hàng.</div>
			<br/>
			<div>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; Cơ quan thuế sẽ thực hiện trả kết quả chấp nhận “Danh sách số hiệu tài khoản thanh toán của người nộp thuế” cho ngân hàng qua Cổng thông tin điện tử của Tổng cục Thuế.
			</div>
			<br/>
		</xsl:if>-->
		<div>           Nếu có vướng mắc, xin vui lòng liên hệ với Nhóm hỗ trợ ứng dụng của CỤC THUẾ ((024) 37689679, số máy lẻ 2180) để được hỗ trợ.</div>
		<br/>
		<div>          Cơ quan thuế thông báo để người nộp thuế biết và thực hiện./.</div>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>